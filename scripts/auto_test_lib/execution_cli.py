"""Thin CLI for the existing auto-test framework's execution contract.

Ownership/selection and verdicts live in execution_catalog/execution_runner.
This module only reads arguments, persists reviewable artifacts and prints them.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path


def register_cli(subparsers):
    check = subparsers.add_parser('execution-check', help='Validate tracked test ownership, not business results')
    check.add_argument('--output', help='Machine-readable ownership inventory')
    check.add_argument('--inventory', help='Human-readable ownership and migration inventory')
    for command in ('execution-plan', 'execution-run'):
        parser = subparsers.add_parser(command)
        parser.add_argument('--profile', default='pr')
        parser.add_argument('--platform', action='append', default=[])
        parser.add_argument('--product-profile', action='append', default=[])
        parser.add_argument('--suite', action='append', default=[])
        parser.add_argument('--target', action='append', default=[])
        parser.add_argument('--variant', action='append', default=[])
        if command == 'execution-plan':
            parser.add_argument('--output')
            parser.add_argument('--from-summary', help='Prior execution summary whose uncertified obligations are re-selected')
            parser.add_argument('--parent-plan', help='Frozen parent plan the re-verification binds to')
        else:
            parser.add_argument('--plan', help='Previously frozen plan; selection flags cannot replace it')
            parser.add_argument('--artifact-dir')
            parser.add_argument('--worker-platform', help='Run one worker partition; final summary still checks every obligation')
            parser.add_argument('--worker-suite', action='append', default=[], help='Run whole suite partitions without splitting paired roles')
            parser.add_argument('--worker-product-profile', help='Run one prepared product artifact partition')
            parser.add_argument('--coverage', action='store_true')
            parser.add_argument('--upstream', action='append', default=[], metavar='NAME=STATUS')
    gates = subparsers.add_parser('execution-gates', help='Run shared prerequisites once for a frozen multi-worker plan')
    gates.add_argument('--plan', required=True)
    gates.add_argument('--artifact-dir', required=True)
    matrix = subparsers.add_parser('execution-matrix', help='Partition a frozen host plan by platform and suite')
    matrix.add_argument('--plan', required=True)
    matrix.add_argument('--output')
    summary = subparsers.add_parser('execution-summary')
    summary.add_argument('--plan', required=True)
    summary.add_argument('--results', action='append', default=[])
    summary.add_argument('--upstream', action='append', default=[], metavar='NAME=STATUS')
    summary.add_argument('--upstream-env', help='Environment variable containing GitHub needs JSON')
    summary.add_argument('--output', required=True)
    coverage = subparsers.add_parser('execution-coverage')
    source = coverage.add_mutually_exclusive_group(required=True)
    source.add_argument('--input', help='Measure one LCOV file only; this does not certify plan completeness')
    source.add_argument('--plan', help='Verify all declared coverage obligations before merging worker evidence')
    coverage.add_argument('--results', action='append', default=[])
    coverage.add_argument('--platform', default='linux')
    coverage.add_argument('--output', help='Merged LCOV destination; a sibling .summary.json preserves the verdict')
    coverage.add_argument('--minimum', type=float, default=38.0)


def write_json(path: Path, payload):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + f'.tmp.{os.getpid()}')
    temporary.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
    temporary.replace(path)


def read_json(path):
    return json.loads(Path(path).read_text(encoding='utf-8'))


def upstream_statuses(items, env_name=None):
    result = {}
    if env_name:
        data = json.loads(os.environ.get(env_name, '{}'))
        if not isinstance(data, dict):
            raise ValueError('upstream environment must contain an object')
        for name, value in data.items():
            result[name] = value.get('result', 'missing') if isinstance(value, dict) else value
    for item in items:
        name, separator, status = item.partition('=')
        if not separator or not name or not status:
            raise ValueError('--upstream must be NAME=STATUS')
        result[name] = status
    return result


def artifact_path(value, recorded_root, actual_root):
    """Relocate downloaded evidence inside its artifact, never follow arbitrary paths."""
    if not isinstance(value, str) or not value:
        raise ValueError('evidence path is missing')
    source = Path(value)
    relative = source.relative_to(Path(recorded_root)) if source.is_absolute() else source
    actual = (actual_root / relative).resolve()
    actual.relative_to(actual_root.resolve())
    if not actual.is_file():
        raise ValueError(f'evidence file missing: {relative}')
    return actual


def _verify_batch_observation(attempt, observation, receipt, machine_path, payload,
                              recorded_root, root):
    """Re-derive a batch attempt's process observation from saved evidence.

    The observation file, its raw batch-lines file and every target slice are
    digest-pinned artifacts; the summary side recomputes the parsed process
    facts and the attributed-failure set instead of trusting execution-side
    status fields. Sibling rows of the same batch (same observation file)
    carry the slices needed for the attribution cross-check; a partial
    artifact cannot certify anything and stays blocked.
    """
    from .machine_events import parse_batch_observation, parse_machine_events
    from .execution_runner import _owns_failure_evidence
    meta_path = artifact_path(observation.get('path'), recorded_root, root)
    if hashlib.sha256(meta_path.read_bytes()).hexdigest() != observation.get('sha256'):
        raise ValueError('batch observation digest mismatch')
    # meta_path is already relocated into this artifact; derive the sibling
    # raw-lines file locally instead of re-relocating an absolute path.
    lines_path = meta_path.with_suffix('.jsonl')
    if not lines_path.is_file():
        raise ValueError('batch observation lines file missing')
    if hashlib.sha256(lines_path.read_bytes()).hexdigest() != observation.get('lines_sha256'):
        raise ValueError('batch observation lines digest mismatch')
    batch_lines = lines_path.read_text(encoding='utf-8', errors='replace').splitlines()
    raw_content = machine_path.read_text(encoding='utf-8', errors='replace').splitlines()
    available = Counter(line.strip() for line in raw_content if line.strip())
    for line in batch_lines:
        stripped = line.strip()
        if not stripped:
            continue
        if not available.get(stripped):
            raise ValueError('batch observation lines are not a subset of the raw machine stream')
        available[stripped] -= 1
    stored = {key: value for key, value in observation.items()
              if key not in ('path', 'sha256', 'lines_sha256')}
    recomputed = parse_batch_observation(
        batch_lines, stored.get('process_exit_code')).to_dict()
    adjudication = ('attributed_failure_targets', 'attribution_complete')
    if any(key not in stored for key in recomputed if key not in adjudication):
        raise ValueError('batch observation is missing parser-derived fields')
    if {key: stored[key] for key in recomputed if key not in adjudication} != \
            {key: recomputed[key] for key in recomputed if key not in adjudication}:
        raise ValueError('batch observation contradicts its saved batch lines')
    if not isinstance(stored.get('attributed_failure_targets'), list) or \
            type(stored.get('attribution_complete')) is not bool:
        raise ValueError('batch observation is missing adjudication fields')
    if stored.get('process_exit_code') != attempt.get('process_exit_code'):
        raise ValueError('batch observation exit code contradicts the saved attempt')
    # Cross-check the derived attribution against every sibling slice saved
    # in this collection. Missing slices make the attribution unverifiable.
    attributed = set()
    for sibling in payload.get('results', []) if isinstance(payload, dict) else []:
        if not isinstance(sibling, dict) or not isinstance(sibling.get('attempts'), list):
            continue
        for sibling_attempt in sibling['attempts']:
            if not isinstance(sibling_attempt, dict):
                continue
            sibling_observation = sibling_attempt.get('batch_observation')
            if not isinstance(sibling_observation, dict) or \
                    sibling_observation.get('path') != observation.get('path'):
                continue
            slice_path = artifact_path(sibling_attempt.get('evidence'), recorded_root, root)
            parsed_slice = parse_machine_events(
                slice_path.read_text(encoding='utf-8', errors='replace').splitlines(),
                None, batch_scope=True).to_dict()
            if _owns_failure_evidence(parsed_slice):
                attributed.add(sibling['target'])
    if sorted(attributed) != sorted(stored.get('attributed_failure_targets') or []):
        raise ValueError('batch attribution contradicts the saved target slices')


def verify_result_files(row, payload, candidate):
    """Successful receipts need the actual downloaded files, not just path strings."""
    if row.get('status') not in ('PASS', 'FLAKY', 'PASS_WITH_SKIPS') and not row.get('attempts'):
        return row
    from .machine_events import parse_machine_events
    root = candidate.parent.resolve()
    recorded_root = payload.get('artifact_root', str(root)) if isinstance(payload, dict) else str(root)
    try:
        attempts = row.get('attempts')
        if not isinstance(attempts, list) or not attempts or any(not isinstance(a, dict) for a in attempts):
            raise ValueError('successful result has no valid attempts')
        for attempt in attempts:
            resolved = {}
            for key in ('log', 'evidence', 'process_receipt'):
                path = artifact_path(attempt.get(key), recorded_root, root)
                digest = hashlib.sha256(path.read_bytes()).hexdigest()
                if digest != attempt.get(key + '_sha256'):
                    raise ValueError(f'evidence digest mismatch: {key}')
                resolved[key] = path
            receipt = read_json(resolved['process_receipt'])
            if not isinstance(receipt, dict):
                raise ValueError('invalid process receipt')
            if (receipt.get('exit_code') != attempt.get('process_exit_code') or
                    receipt.get('command') != attempt.get('command') or
                    receipt.get('log_sha256') != attempt.get('log_sha256')):
                raise ValueError('process receipt contradicts saved attempt')
            from .execution_runner import _validate_context_binding, execution_config_sha256
            _validate_context_binding(attempt)
            meta = attempt['execution_context']
            if receipt.get('execution_context') != meta:
                raise ValueError('process and attempt execution context mismatch')
            context_path = artifact_path(meta['path'], recorded_root, root)
            if hashlib.sha256(context_path.read_bytes()).hexdigest() != meta['sha256']:
                raise ValueError('startup execution context digest mismatch')
            context = read_json(context_path)
            if context != meta['value'] or execution_config_sha256(attempt['instance'], context) != attempt['fingerprint']['config_sha256']:
                raise ValueError('startup execution context contradicts saved fingerprint')
            from .browser_sqlite_fixture import validate_preparation_evidence
            sqlite_meta = attempt.get('browser_sqlite_preparation')
            if receipt.get('browser_sqlite_preparation') != sqlite_meta:
                raise ValueError('BROWSER_SQLITE_PROCESS_ATTEMPT_MISMATCH')
            validate_preparation_evidence(attempt['instance'], sqlite_meta, attempt.get('related_evidence'),
                attempt.get('command'), attempt.get('process_receipt'),
                lambda value: artifact_path(value, recorded_root, root))
            if attempt['instance'].get('suite') == 'backend-contract':
                from .execution_adapters import validate_backend_manifest_evidence
                backend = attempt.get('backend_manifest_evidence')
                if (receipt.get('backend_manifest_evidence') != backend or
                        receipt.get('product_artifact') != attempt.get('product_artifact') or
                        backend not in attempt.get('related_evidence', [])):
                    raise ValueError('BACKEND_MANIFEST_PROCESS_ATTEMPT_MISMATCH')
                validate_backend_manifest_evidence(attempt['instance'], attempt.get('product_artifact'), backend,
                    lambda value: artifact_path(value, recorded_root, root))
                fixture = hashlib.sha256(((row.get('source_fingerprint') or 'synthetic') +
                    attempt['product_artifact']['fingerprint']).encode()).hexdigest()
                if attempt['fingerprint'].get('fixture_fingerprint') != fixture:
                    raise ValueError('BACKEND_FIXTURE_FINGERPRINT_MISMATCH')
            machine = artifact_path(receipt.get('machine'), recorded_root, root)
            if hashlib.sha256(machine.read_bytes()).hexdigest() != receipt.get('machine_sha256'):
                raise ValueError('raw machine stream digest mismatch')
            observation = attempt.get('batch_observation')
            if observation is not None:
                _verify_batch_observation(attempt, observation, receipt, machine, payload,
                                          recorded_root, root)
                parsed = parse_machine_events(resolved['evidence'].read_text(encoding='utf-8').splitlines(),
                                              None, batch_scope=True).to_dict()
            else:
                parsed = parse_machine_events(resolved['evidence'].read_text(encoding='utf-8').splitlines(),
                                              attempt['process_exit_code']).to_dict()
            if parsed != attempt.get('parsed'):
                raise ValueError('parsed result differs from collected machine events')
            for evidence in attempt.get('related_evidence', []):
                path = artifact_path(evidence.get('path'), recorded_root, root)
                if hashlib.sha256(path.read_bytes()).hexdigest() != evidence.get('sha256'):
                    raise ValueError('related evidence digest mismatch')
            if attempt.get('native_evidence'):
                path = artifact_path(attempt['native_evidence'], recorded_root, root)
                if hashlib.sha256(path.read_bytes()).hexdigest() != attempt.get('native_evidence_sha256'):
                    raise ValueError('native evidence digest mismatch')
            if attempt.get('coverage'):
                path = artifact_path(attempt['coverage'], recorded_root, root)
                if hashlib.sha256(path.read_bytes()).hexdigest() != attempt.get('coverage_sha256'):
                    raise ValueError('coverage digest mismatch')
                command = attempt.get('command', [])
                if '--coverage' not in command or '--coverage-path' not in command:
                    raise ValueError('coverage was not requested by the recorded process')
                index = command.index('--coverage-path') + 1
                if index >= len(command) or artifact_path(command[index], recorded_root, root) != path:
                    raise ValueError('coverage path contradicts the recorded process')
        companion = row.get('companion_evidence')
        if companion:
            if not isinstance(companion, dict):
                raise ValueError('invalid companion receipt')
            if companion.get('kind') == 'kill-replay-gate':
                if any(companion.get(a) != row.get(b) for a, b in (
                        ('instance_id', 'id'), ('target', 'target'), ('platform', 'platform'))):
                    raise ValueError('kill-replay instance identity mismatch')
                expected = {'path': attempts[-1]['process_receipt'],
                            'sha256': attempts[-1]['process_receipt_sha256']}
                if companion.get('phases', {}).get('verify') != expected:
                    raise ValueError('kill-replay verify receipt differs from the actual test attempt')
                from .execution_adapters import verify_kill_replay_evidence
                errors = verify_kill_replay_evidence(companion,
                    lambda value: artifact_path(value, recorded_root, root))
                if errors:
                    raise ValueError('kill-replay evidence: ' + '; '.join(errors))
            elif companion.get('kind') == 'coordinator-gate':
                if any(companion.get(a) != row.get(b) for a, b in (
                        ('instance_id', 'id'), ('target', 'target'), ('mode', 'variant'))):
                    raise ValueError('coordinator instance identity mismatch')
                from .execution_adapters import verify_coordinator_evidence
                errors = verify_coordinator_evidence(companion,
                    lambda value: artifact_path(value, recorded_root, root))
                if errors:
                    raise ValueError('coordinator evidence: ' + '; '.join(errors))
            else:
                verified = verify_result_files(companion, payload, candidate)
                if verified.get('status') != 'PASS':
                    raise ValueError('companion evidence failed verification')
        return row
    except (OSError, ValueError, KeyError, TypeError) as error:
        return {**row, 'status': 'BLOCKED', 'reason_code': 'ARTIFACT_EVIDENCE_MISSING_OR_INVALID',
                'evidence_error': str(error)}


def load_results(paths, *, locations=None):
    records = []
    seen_files = set()
    for value in paths:
        path = Path(value)
        files = sorted(path.rglob('results.json')) if path.is_dir() else [path]
        for candidate in files:
            resolved = candidate.resolve()
            if resolved in seen_files or not candidate.is_file():
                continue  # Missing files remain missing obligations in reconciliation.
            seen_files.add(resolved)
            payload = read_json(candidate)
            rows = payload.get('results') if isinstance(payload, dict) else payload
            if not isinstance(rows, list) or any(not isinstance(row, dict) for row in rows):
                raise ValueError(f'invalid result collection: {candidate}')
            for row in rows:
                records.append(verify_result_files(row, payload, candidate))
                if locations is not None:
                    locations.setdefault(row.get('id'), []).append((payload, candidate))
    return records


def load_gates(paths, plan):
    gates = {}
    for value in paths:
        path = Path(value)
        files = sorted(path.rglob('gates.json')) if path.is_dir() else []
        for candidate in files:
            payload = read_json(candidate)
            if not isinstance(payload, dict):
                raise ValueError(f'invalid gate collection: {candidate}')
            for name, row in payload.items():
                if name not in plan.get('gates', []):
                    raise ValueError(f'undeclared gate receipt: {name}')
                if not isinstance(row, dict):
                    raise ValueError(f'invalid gate receipt: {name}')
                mismatch = [key for key in ('commit', 'profile', 'source_fingerprint')
                            if not plan.get(key) or row.get(key) != plan[key]]
                if mismatch:
                    row = {**row, 'status': 'BLOCKED', 'reason_code': 'STALE_GATE_EVIDENCE',
                           'detail': f'{candidate}: mismatched ' + ', '.join(mismatch)}
                elif row.get('status') == 'PASS' and (row.get('exit_code') != 0 or not row.get('log')):
                    row = {**row, 'status': 'BLOCKED', 'reason_code': 'INVALID_GATE_EVIDENCE',
                           'detail': f'{candidate}: PASS needs a zero exit code and a log location'}
                if row.get('status') == 'PASS':
                    try:
                        log = artifact_path(row.get('log'), row.get('artifact_root', str(candidate.parent)), candidate.parent)
                        if hashlib.sha256(log.read_bytes()).hexdigest() != row.get('log_sha256'):
                            raise ValueError('gate log digest mismatch')
                    except (OSError, ValueError, TypeError) as error:
                        row = {**row, 'status': 'BLOCKED', 'reason_code': 'INVALID_GATE_EVIDENCE',
                               'detail': str(error)}
                previous = gates.get(name)
                # A later successful shard cannot hide an earlier failed gate.
                if previous and previous.get('status') != 'PASS':
                    continue
                gates[name] = row
    return gates


#: Attribution buckets for CI summaries. Every status/reason pair maps to one
#: bucket; leftovers fall into "other" so nothing can silently disappear.
ATTRIBUTION_BUCKETS = (
    ('business_assertion', {'BUSINESS_ASSERTION_FAIL'}),
    ('timeout_infra', {'INFRA_FAIL', 'INFRA_RETRY_EXHAUSTED', 'RUNNER_TIMEOUT'}),
    ('process_crash', {'RUNNER_CRASH'}),
    ('not_executed', {'ZERO_EXECUTED', 'MISSING_RESULT', 'ALL_SKIPPED', 'PLANNED'}),
    ('environment', {'ENV_MISSING'}),
    ('evidence_fault', {'INCOMPLETE_EVIDENCE', 'INVALID_MACHINE_EVENTS',
                        'ARTIFACT_EVIDENCE_MISSING_OR_INVALID', 'PROCESS_RECEIPT_MISMATCH',
                        'RESULT_COUNT_MISMATCH', 'STALE_PLAN_RESULT', 'RESULT_INSTANCE_MISMATCH',
                        'MISSING_COVERAGE_RESULT', 'PRODUCT_EVIDENCE_MISSING'}),
)


def attribution_breakdown(rows):
    """Bucket every non-PASS obligation by its failure attribution."""
    buckets = Counter()
    details = []
    for row in rows:
        if row.get('status') == 'PASS':
            continue
        reason = str(row.get('reason_code') or row.get('status') or 'UNKNOWN')
        for name, codes in ATTRIBUTION_BUCKETS:
            if reason in codes:
                buckets[name] += 1
                break
        else:
            buckets['other'] += 1
        if row.get('status') == 'FAIL':
            attempts = row.get('attempts') or []
            first = ((attempts[0].get('parsed') or {}).get('first_failure') or {}) if attempts else {}
            command = (attempts[-1].get('command') or []) if attempts else []
            repro = ' '.join(str(part) for part in command[:3] + [row.get('target', '')]) if command else ''
            details.append({'target': row.get('target'), 'reason_code': reason,
                            'first_failure': first, 'repro': repro,
                            'attempt_count': len(attempts)})
    return {'buckets': dict(buckets), 'business_failures': details}


def print_summary(summary):
    status = summary.get('status', summary.get('test_status', 'BLOCKED'))
    rows = summary.get('results', [])
    counts = Counter(row.get('status', 'UNKNOWN') for row in rows)
    breakdown = attribution_breakdown(rows)
    print(json.dumps({'status': status, 'reason_code': summary.get('reason_code'),
                      'counts': dict(counts), 'exit_code': summary.get('exit_code'),
                      'scope': summary.get('scope'),
                      'complete_regression': summary.get('complete_regression', False),
                      'attribution': breakdown}, ensure_ascii=False))
    if os.environ.get('GITHUB_STEP_SUMMARY'):
        partial = summary.get('scope') == 'reverify' or not summary.get('complete_regression', False)
        headline = 'Partial reconciliation — never claim a full regression pass' if partial else 'Full regression'
        with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
            stream.write(f'## Test reconciliation: {status} ({headline})\n\n')
            stream.write('Planning and static inventory checks are separate from executed test evidence.\n\n')
            for name, count in sorted(counts.items()):
                stream.write(f'- {name}: {count}\n')
            stream.write('\n### Failure attribution\n\n')
            stream.write('| bucket | targets |\n|---|---|\n')
            for name, count in sorted(breakdown['buckets'].items()):
                stream.write(f'| {name} | {count} |\n')
            if breakdown['business_failures']:
                stream.write('\n### Business failures (first evidence, deterministic repro)\n\n')
                for item in breakdown['business_failures'][:20]:
                    attempt_note = f' (attempt {item["attempt_count"]})' if item['attempt_count'] > 1 else ''
                    message = str((item.get('first_failure') or {}).get('message') or '').strip().splitlines()
                    stream.write(f'- `{item["target"]}`{attempt_note} — {item["reason_code"]}\n')
                    if message:
                        stream.write(f'  - {message[0][:300]}\n')
                    if item.get('repro'):
                        stream.write(f'  - repro: `{item["repro"]}`\n')
            stream.write('\n### Targeted re-verification\n\n')
            stream.write('```bash\n')
            stream.write('python3 scripts/auto_test.py execution-plan '
                         '--from-summary <summary.json> --parent-plan <plan.json> --output reverify-plan.json\n')
            stream.write('python3 scripts/auto_test.py execution-run --plan reverify-plan.json --artifact-dir ... \n')
            stream.write('```\n\n')
            stream.write('A reverify summary is partial by contract (`scope: reverify`, '
                         '`complete_regression: false`); only a fresh full plan certifies full regression.\n\n')


def coverage_metrics(path, minimum):
    """Use unique source/line keys; merged LCOV must not inflate denominators."""
    if not 0 <= minimum <= 100:
        raise ValueError('--minimum must be between 0 and 100')
    lines = {}
    source = None
    for line in Path(path).read_text(encoding='utf-8').splitlines():
        if line.startswith('SF:'):
            source = line[3:]
        elif line.startswith('DA:'):
            if not source:
                raise ValueError('LCOV line has no source')
            number, count, *_ = line[3:].split(',')
            key = source, int(number)
            lines[key] = max(lines.get(key, 0), int(count))
        elif line == 'end_of_record':
            source = None
    if not lines:
        raise ValueError('coverage contains zero source lines')
    covered = sum(count > 0 for count in lines.values())
    percent = covered / len(lines) * 100
    return {'covered_lines': covered, 'source_lines': len(lines), 'percent': percent,
            'minimum': minimum, 'threshold_met': percent >= minimum}


def coverage_check(path, minimum):
    metrics = coverage_metrics(path, minimum)
    print(f'Coverage measurement: {metrics["covered_lines"]}/{metrics["source_lines"]} lines = '
          f'{metrics["percent"]:.2f}% (required {minimum:.2f}%); no plan completeness claim')
    return 0 if metrics['threshold_met'] else 1


def coverage_from_results(plan, paths, platform, destination, minimum):
    """Reconcile every eligible instance before deduplicating its LCOV files."""
    from .execution_runner import reconcile, merge_coverage_files
    locations = {}
    rows = load_results(paths, locations=locations)
    reconciled = reconcile(plan, rows, worker_platform=platform, require_gates=False, coverage_only=True)
    files, missing = [], []
    for row in reconciled['results']:
        if row['status'] != 'PASS':
            missing.append({'id': row['id'], 'reason_code': row.get('reason_code', 'INCOMPLETE_EVIDENCE')})
            continue
        payload, candidate = locations[row['id']][0]
        recorded_root = payload.get('artifact_root', str(candidate.parent)) if isinstance(payload, dict) else str(candidate.parent)
        attempts = row.get('attempts', [])
        if not attempts or not all(attempt.get('coverage') for attempt in attempts):
            missing.append({'id': row['id'], 'reason_code': 'MISSING_COVERAGE_RESULT'})
            continue
        files.extend(artifact_path(attempt['coverage'], recorded_root, candidate.parent.resolve())
                     for attempt in attempts)
    destination = Path(destination)
    merge_coverage_files(files, destination)
    metrics = coverage_metrics(destination, minimum) if files else None
    code = reconciled['exit_code']
    if missing or reconciled['issues'] or not files:
        code = code or 2
    elif metrics and not metrics['threshold_met']:
        code = 1
    return {'status': {0: 'PASS', 1: 'FAIL', 2: 'BLOCKED'}[code], 'exit_code': code,
            'reason_code': 'INCOMPLETE_COVERAGE_EVIDENCE' if missing or not files or reconciled['issues'] else (
                'COVERAGE_BELOW_THRESHOLD' if code else 'NONE'),
            'commit': plan.get('commit'), 'profile': plan.get('profile'), 'platform': platform,
            'scope': 'coverage', 'complete_regression': False,
            'expected_instances': reconciled['expected_instances'],
            'verified_instances': len(reconciled['results']) - len(missing),
            'missing_evidence': missing, 'issues': reconciled['issues'],
            'coverage_files': len(set(files)), 'coverage': metrics, 'output': str(destination)}


def validate_saved_plan(root, plan, catalog):
    expected = catalog.build_plan(root, profile=plan['profile'], **plan.get('selectors', {}))
    for key in ('commit', 'source_fingerprint', 'instances', 'gates', 'scope', 'full_regression'):
        if expected.get(key) != plan.get(key):
            raise ValueError(f'PLAN_{key.upper()}_MISMATCH: regenerate a plan for this source and declared scope')
    return plan


def _parent_plan_digest(parent):
    return hashlib.sha256(json.dumps(parent, sort_keys=True, ensure_ascii=False).encode()).hexdigest()


def build_reverify_plan(root, args, catalog):
    """Derive a machine-readable re-verification plan from a prior summary.

    The plan re-selects exactly the obligations the parent run could not
    certify (FAIL/BLOCKED/FLAKY/never-executed) on the same frozen source.
    Identity is bound to the parent plan digest; a source change invalidates
    the parent snapshot instead. The scope stays ``reverify`` with
    ``full_regression`` false, so no summary can present it as a full pass.
    """
    if not getattr(args, 'from_summary', None) or not getattr(args, 'parent_plan', None):
        raise ValueError('--from-summary requires --parent-plan (and vice versa)')
    if args.platform or args.product_profile or args.suite or args.target or args.variant or args.profile != 'pr':
        raise ValueError('--from-summary cannot be combined with selection arguments')
    parent = read_json(args.parent_plan)
    validate_saved_plan(root, parent, catalog)
    summary = read_json(args.from_summary)
    for key in ('commit', 'profile', 'source_fingerprint'):
        if summary.get(key) != parent.get(key):
            raise ValueError(f'REVERIFY_SOURCE_MISMATCH: summary {key} differs from the parent plan; '
                             'fix the source and run a fresh full plan instead')
    instances, selected_ids = [], []
    for row in parent.get('instances', []):
        item = dict(row)
        reported = next((candidate for candidate in (summary.get('results') or [])
                         if isinstance(candidate, dict) and candidate.get('id') == row.get('id')), None)
        status = (reported or {}).get('status', 'MISSING_RESULT')
        if row.get('selected') and status != 'PASS':
            selected_ids.append(row['id'])
        else:
            item['selected'] = False
        instances.append(item)
    if not selected_ids:
        raise ValueError('EMPTY_REVERIFY_PLAN: the parent summary certifies every obligation')
    return dict(parent, kind='reverify', scope='reverify', full_regression=False,
                instances=instances, parent=parent,
                reverify={'parent_plan_sha256': _parent_plan_digest(parent),
                          'from_summary': str(args.from_summary),
                          'selected_instance_ids': selected_ids})


def validate_reverify_plan(root, plan, catalog):
    """Execute-side validation of a derived re-verification plan.

    The parent snapshot is regenerated from the checked-out source exactly
    like a fresh plan; the derived subset may only narrow that snapshot and
    must never mutate instance contracts or claim full regression.
    """
    parent = plan.get('parent')
    if not isinstance(parent, dict):
        raise ValueError('REVERIFY_PLAN_INVALID: missing parent plan')
    validate_saved_plan(root, parent, catalog)
    for key in ('commit', 'profile', 'source_fingerprint', 'gates'):
        if plan.get(key) != parent.get(key):
            raise ValueError(f'REVERIFY_PLAN_{key.upper()}_MISMATCH')
    if plan.get('scope') != 'reverify' or plan.get('full_regression'):
        raise ValueError('REVERIFY_PLAN_MUST_STAY_PARTIAL')
    if (plan.get('reverify') or {}).get('parent_plan_sha256') != _parent_plan_digest(parent):
        raise ValueError('REVERIFY_PARENT_BINDING_MISMATCH')
    parent_by_id = {i['id']: i for i in parent['instances']}
    if len(parent_by_id) != len(parent['instances']) or \
            {i['id'] for i in plan['instances']} != set(parent_by_id):
        raise ValueError('REVERIFY_INSTANCE_SET_MISMATCH')
    for item in plan['instances']:
        source = parent_by_id[item['id']]
        strip = lambda row: {key: value for key, value in row.items() if key != 'selected'}
        if strip(item) != strip(source):
            raise ValueError('REVERIFY_INSTANCE_MUTATION: ' + item['id'])
        if item.get('selected') and not source.get('selected'):
            raise ValueError('REVERIFY_SELECTION_EXPANDS_PARENT: ' + item['id'])
    if not any(i.get('selected') for i in plan['instances']):
        raise ValueError('EMPTY_REVERIFY_PLAN')
    return plan


def run_cli(args, root: Path, reports: Path):
    from . import execution_catalog as catalog
    try:
        if args.command == 'execution-coverage':
            if args.input:
                if args.results or args.output:
                    raise ValueError('--input cannot certify --results; use --plan')
                return coverage_check(args.input, args.minimum)
            if not args.results or not args.output:
                raise ValueError('--plan coverage requires --results and --output')
            plan = validate_saved_plan(root, read_json(args.plan), catalog)
            summary = coverage_from_results(plan, args.results, args.platform, args.output, args.minimum)
            write_json(Path(args.output).with_suffix('.summary.json'), summary)
            print(json.dumps({key: value for key, value in summary.items() if key != 'missing_evidence'}, ensure_ascii=False))
            return summary['exit_code']
        if args.command == 'execution-matrix':
            from .execution_runner import host_worker_matrix
            plan = validate_saved_plan(root, read_json(args.plan), catalog)
            matrix = host_worker_matrix(plan)
            if args.output:
                write_json(Path(args.output), matrix)
            else:
                print(json.dumps(matrix))
            return 0
        if args.command == 'execution-gates':
            from .execution_gates import run_gates
            plan = validate_saved_plan(root, read_json(args.plan), catalog)
            output = Path(args.artifact_dir).resolve()
            gates = run_gates(root, plan, output / 'gates', dict(os.environ))
            write_json(output / 'gates.json', gates)
            status = 'FAIL' if any(r['status'] == 'FAIL' for r in gates.values()) else (
                'BLOCKED' if any(r['status'] != 'PASS' for r in gates.values()) else 'PASS')
            code = {'PASS': 0, 'FAIL': 1, 'BLOCKED': 2}[status]
            write_json(output / 'gate-summary.json', {'status': status, 'exit_code': code,
                       'evidence_level': 'static-check', 'commit': plan['commit'],
                       'profile': plan['profile'], 'gates': gates})
            print(f'Static prerequisites: {status}; no business tests executed. Evidence: {output}')
            return code
        if args.command == 'execution-summary':
            from .execution_runner import reconcile
            loaded = read_json(args.plan)
            plan = (validate_reverify_plan(root, loaded, catalog)
                    if isinstance(loaded, dict) and loaded.get('kind') == 'reverify'
                    else validate_saved_plan(root, loaded, catalog))
            from .execution_gates import merge_gate_statuses
            upstream = merge_gate_statuses(load_gates(args.results, plan), upstream_statuses(args.upstream, args.upstream_env))
            for gate in plan.get('gates', []):
                upstream.setdefault(gate, 'missing')
            summary = reconcile(plan, load_results(args.results), upstream=upstream)
            write_json(Path(args.output), summary)
            print_summary(summary)
            return summary['exit_code']
        ownership = catalog.build_catalog(root)
        if ownership.get('errors'):
            for error in ownership['errors']:
                print(f'OWNERSHIP_ERROR: {error}', file=sys.stderr)
            if args.command == 'execution-check' and args.output:
                write_json(Path(args.output), ownership)
            return 1
        if args.command == 'execution-check':
            if args.output:
                write_json(Path(args.output), ownership)
            if args.inventory:
                path = Path(args.inventory)
                path.parent.mkdir(parents=True, exist_ok=True)
                plan = catalog.build_plan(root, profile='pr')
                path.write_text(catalog.render_catalog_markdown(ownership, plan, catalog.load_contract(root)), encoding='utf-8')
            print('Static ownership valid; no business tests executed. ' + json.dumps(ownership['counts'], ensure_ascii=False))
            return 0
        if getattr(args, 'from_summary', None) or getattr(args, 'parent_plan', None):
            plan = build_reverify_plan(root, args, catalog)
            if args.output:
                write_json(Path(args.output), plan)
                selected = sum(bool(row.get('selected')) for row in plan['instances'])
                print(f'REVERIFY PLANNED: {selected} of {len(plan["instances"])} instances; '
                      f'partial scope bound to parent plan {plan["reverify"]["parent_plan_sha256"][:12]}. {args.output}')
            else:
                print(json.dumps(plan, indent=2, ensure_ascii=False))
            return 0
        if getattr(args, 'plan', None):
            if args.platform or args.product_profile or args.suite or args.target or args.variant or args.profile != 'pr':
                raise ValueError('--plan cannot be combined with selection arguments')
            loaded = read_json(args.plan)
            plan = (validate_reverify_plan(root, loaded, catalog)
                    if isinstance(loaded, dict) and loaded.get('kind') == 'reverify'
                    else validate_saved_plan(root, loaded, catalog))
        else:
            plan = catalog.build_plan(root, profile=args.profile,
                                      platforms=args.platform or None, products=args.product_profile or None,
                                      suites=args.suite or None, targets=args.target or None, variants=args.variant or None)
        if args.command == 'execution-plan':
            if args.output:
                write_json(Path(args.output), plan)
                selected = sum(bool(row.get('selected')) for row in plan['instances'])
                print(f'PLANNED: {selected} selected instances; no tests executed. {args.output}')
            else:
                print(json.dumps(plan, indent=2, ensure_ascii=False))
            return 0
        from .execution_runner import run_plan
        output = (Path(args.artifact_dir) if args.artifact_dir else reports / ('execution-' + datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S.%fZ'))).resolve()
        from .execution_gates import run_gates, merge_gate_statuses
        output.mkdir(parents=True, exist_ok=True)
        write_json(output / 'plan.json', plan)
        is_worker = bool(args.worker_platform or args.worker_suite or args.worker_product_profile)
        gates = {} if is_worker else run_gates(root, plan, output / 'gates', dict(os.environ))
        if gates:
            write_json(output / 'gates.json', gates)
        upstream = merge_gate_statuses(gates, upstream_statuses(args.upstream))
        report = run_plan(root, plan, output, env=dict(os.environ),
                          worker_platform=args.worker_platform, worker_suites=args.worker_suite or None,
                          worker_product_profile=args.worker_product_profile, coverage=args.coverage, upstream=upstream)
        # results.json is the sole reconciliation input; summaries are not reimported.
        write_json(output / 'results.json', {'artifact_root': str(output), 'results': report.get('results', [])})
        summary = report.get('summary', report)
        write_json(output / 'summary.json', summary)
        print_summary(summary)
        print(f'Evidence: {output.resolve()}')
        return report.get('exit_code', summary.get('exit_code', 2))
    except (ValueError, OSError, KeyError, TypeError) as error:
        failure = {'status': 'BLOCKED', 'reason_code': 'INVALID_OR_MISSING_EVIDENCE',
                   'detail': str(error), 'results': [], 'exit_code': 2}
        if args.command == 'execution-summary':
            write_json(Path(args.output), failure)
        elif args.command == 'execution-coverage' and args.output:
            write_json(Path(args.output).with_suffix('.summary.json'), failure)
        print(json.dumps(failure, ensure_ascii=False), file=sys.stderr)
        return 2
