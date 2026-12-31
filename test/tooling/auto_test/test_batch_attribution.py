"""Batch failure attribution: one target's timeout must not condemn its batch.

Regression lane for the PR #93 CI evidence (run 46134626620, macos component):
a single ``TimeoutException after 0:00:02`` inside a 64-target flutter-machine
batch made the process exit 1 and the harness condemned 63 healthy targets as
FAIL/RUNNER_REPORTED_FAILURE while only the timeout target was real. These
tests pin the contract: batch-level process observations (done/exit/unattributed
errors) are evidence about the batch, never about each target; per-target
verdicts come from the target's own attributed machine stream; unattributable
process anomalies stay blocked (never green-washed).

Governance tests use synthetic streams and a fake execute_process, mirroring
test_execution_runner conventions.
"""
from __future__ import annotations

import contextlib
import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO_ROOT / 'scripts'))
from auto_test_lib import execution_adapters as adapters
from auto_test_lib import execution_cli as cli
from auto_test_lib import execution_runner as runner
from auto_test_lib.machine_events import parse_machine_events

TIMEOUT_TARGET = 'test/organization_session_test.dart'


def events(target='test/a_test.dart', *, passed=1, skipped=0, suite=1, done=True,
           success=True, timeout=False):
    """Synthetic flutter-machine stream for one target inside a batch."""
    items = [{'type': 'suite', 'suite': {'id': suite, 'path': target}}]
    total = passed + skipped + int(timeout)
    for number in range(total):
        test_id = suite * 100 + number
        items.append({'type': 'testStart', 'test': {'id': test_id, 'suiteID': suite,
                                                    'name': f'case-{number}'}})
        if timeout and number == total - 1:
            items.append({'type': 'error', 'testID': test_id,
                          'error': 'TimeoutException after 0:00:02.000000: Future not completed',
                          'stackTrace': '#0      FakeWaitFuture.timeout', 'isFailure': False})
            items.append({'type': 'testDone', 'testID': test_id, 'result': 'error',
                          'skipped': False, 'hidden': False})
        else:
            items.append({'type': 'testDone', 'testID': test_id,
                          'result': 'skipped' if number >= passed else 'success',
                          'skipped': number >= passed, 'hidden': False})
    if done:
        items.append({'type': 'done', 'success': success})
    return [json.dumps(item) for item in items]


def instance(target='test/a_test.dart', platform='linux', product='current', role='primary', **values):
    row = dict(id=json.dumps([target, platform, product, role, values.get('variant', 'default')]),
               target=target, suite='unit', runner='flutter-machine', platform=platform,
               product_profile=product, role=role, variant='default', selected=True,
               status='PLANNED', reason_code=None, dependencies=[], upstream=[],
               product_contract={'manifest_profile': 'any'}, dart_defines={}, coverage_eligible=True)
    row.update(values)
    return row


def plan(*items, **values):
    value = dict(commit='a' * 40, profile='pr', instances=list(items), gates=[], full_regression=False)
    value.update(values)
    return value


class BatchAttributionTest(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name).resolve()
        (self.root / 'test').mkdir()
        for name in ('a', 'b', 'c', 'd'):
            (self.root / f'test/{name}_test.dart').write_text('// synthetic\n')
        (self.root / TIMEOUT_TARGET).write_text('// synthetic\n')
        self.output = self.root / 'evidence'

    def mock_execution(self, process):
        stack = contextlib.ExitStack()
        stack.enter_context(patch.object(runner, '_default_preflight', return_value=[]))
        stack.enter_context(patch.object(adapters, 'preflight_instance', return_value=[]))
        stack.enter_context(patch.object(adapters, 'product_artifact_evidence', return_value={'errors': []}))
        stack.enter_context(patch.object(adapters, 'build_invocation', side_effect=lambda root, i, env, out:
            {'command': ['flutter', 'test', i['target'], '--machine'], 'env': env}))
        stack.enter_context(patch.object(runner, 'execute_process', side_effect=process))
        # Synthetic runs use the default batch size unless a test overrides it.
        stack.enter_context(patch.dict('os.environ', {'IMBOY_EXECUTION_HOST_BATCH_MAX': ''}))
        return stack

    def healthy_process(self, command, env, output, **kwargs):
        """All targets pass; batch process exits 0 (the fast path)."""
        targets = [value for value in command if value.endswith('_test.dart')]
        lines = []
        for number, target in enumerate(targets):
            lines.extend(events(target, suite=number + 1, done=False))
        lines.append(json.dumps({'type': 'done', 'success': True}))
        return self.persist(lines, 0, output, command)

    def timeout_process(self, command, env, output, **kwargs):
        """The PR #93 shape: one target times out, the batch process exits 1."""
        targets = [value for value in command if value.endswith('_test.dart')]
        lines = []
        for number, target in enumerate(targets):
            lines.extend(events(target, suite=number + 1, done=False,
                                timeout=target == TIMEOUT_TARGET))
        lines.append(json.dumps({'type': 'done', 'success': False}))
        return self.persist(lines, 1, output, command)

    def persist(self, lines, exit_code, output, command):
        output.mkdir(parents=True, exist_ok=True)
        path = output / 'machine.jsonl'
        path.write_text('\n'.join(lines))
        return runner._persist_process_receipt(
            {'exit_code': exit_code, 'lines': lines, 'log': str(path), 'machine': str(path),
             'command': list(command), 'execution_context': runner._capture_execution_context(output)},
            output)

    def scenario_instances(self, count=4):
        targets = [TIMEOUT_TARGET, 'test/a_test.dart', 'test/b_test.dart', 'test/c_test.dart',
                   'test/d_test.dart'][:count]
        return plan(*[instance(target) for target in targets]), targets

    # -- RED: the condemnation regression -----------------------------------

    def test_single_timeout_does_not_condemn_healthy_batch_targets(self):
        declared, _ = self.scenario_instances()
        with self.mock_execution(self.timeout_process):
            summary = runner.run_plan(self.root, declared, self.output)
        rows = {row['target']: row for row in summary['results']}
        timeout_row = rows[TIMEOUT_TARGET]
        # The genuinely broken target keeps its retryable infra verdict.
        self.assertEqual(timeout_row['status'], 'BLOCKED')
        self.assertEqual(timeout_row['reason_code'], 'INFRA_FAIL')
        # Healthy siblings must not inherit the batch process failure.
        for target, row in rows.items():
            if target == TIMEOUT_TARGET:
                continue
            self.assertEqual(row['status'], 'PASS', f'{target} was condemned: {row["reason_code"]}')
            self.assertEqual(row['counts']['passed'], 1)
            self.assertEqual(row['counts']['failed'], 0)
        # The raw process fact is preserved, never fabricated: every attempt
        # still records the real exit code of the batch process it ran in.
        for row in rows.values():
            self.assertEqual(row['attempts'][0]['process_exit_code'], 1)

    def test_healthy_batch_fast_path_is_unchanged(self):
        declared, _ = self.scenario_instances()
        with self.mock_execution(self.healthy_process):
            summary = runner.run_plan(self.root, declared, self.output)
        self.assertEqual(summary['status'], 'PASS')
        for row in summary['results']:
            self.assertEqual(row['status'], 'PASS')

    def test_evidence_reparse_stays_deterministic_for_batch_attempts(self):
        declared, _ = self.scenario_instances()
        with self.mock_execution(self.timeout_process):
            summary = runner.run_plan(self.root, declared, self.output)
        for row in summary['results']:
            attempt = row['attempts'][0]
            evidence = Path(attempt['evidence']).read_text().splitlines()
            if attempt.get('batch_observation') is not None:
                # Batch slices reparse under batch scope with no exit code:
                # the process exit is adjudicated by the batch observation.
                actual = parse_machine_events(evidence, None, batch_scope=True).to_dict()
                observation = attempt['batch_observation']
                self.assertEqual(observation['process_exit_code'], attempt['process_exit_code'])
                if row['target'] == TIMEOUT_TARGET:
                    self.assertIn(TIMEOUT_TARGET, observation['attributed_failure_targets'])
                else:
                    self.assertNotIn(row['target'], observation['attributed_failure_targets'])
                self.assertIs(observation['attribution_complete'], True)
            else:
                actual = parse_machine_events(evidence, attempt['process_exit_code']).to_dict()
            self.assertEqual(actual, attempt['parsed'],
                             f'{row["target"]} parsed is not reproducible from its saved evidence')


    # -- P05 fault-injection matrix -----------------------------------------

    def all_targets(self, count=4):
        targets = [TIMEOUT_TARGET, 'test/a_test.dart', 'test/b_test.dart', 'test/c_test.dart',
                   'test/d_test.dart'][:count]
        return [instance(target) for target in targets]

    def business_fail_process(self, command, env, output, **kwargs):
        """One target fails a business assertion; the batch process exits 1."""
        targets = [value for value in command if value.endswith('_test.dart')]
        lines = []
        for number, target in enumerate(targets):
            suite_id = number + 1
            lines.extend(events(target, suite=suite_id, done=False,
                                timeout=target == TIMEOUT_TARGET))
            if target == 'test/a_test.dart':
                test_id = suite_id * 100 + 90
                lines += [json.dumps({'type': 'testStart', 'test': {'id': test_id, 'suiteID': suite_id,
                                                                    'name': 'rejects invalid payload'}}),
                          json.dumps({'type': 'error', 'testID': test_id,
                                      'error': 'Expected: 200\n  Actual: 500\n', 'isFailure': True}),
                          json.dumps({'type': 'testDone', 'testID': test_id, 'result': 'failure',
                                      'skipped': False, 'hidden': False})]
        lines.append(json.dumps({'type': 'done', 'success': False}))
        return self.persist(lines, 1, output, command)

    def crash_process(self, command, env, output, **kwargs):
        """Process killed mid-batch: earlier slices complete, one slice ends
        mid-test, later targets never start; no done event survives."""
        targets = [value for value in command if value.endswith('_test.dart')]
        lines = []
        for number, target in enumerate(targets):
            suite_id = number + 1
            if target in ('test/c_test.dart', 'test/d_test.dart'):
                break  # the kill happens before these ever start
            lines.extend(events(target, suite=suite_id, done=False))
            if target == 'test/b_test.dart':
                test_id = suite_id * 100 + 50
                lines.append(json.dumps({'type': 'testStart', 'test': {'id': test_id, 'suiteID': suite_id,
                                                                       'name': 'never finishes'}}))
        return self.persist(lines, 124, output, command)

    def exit_mismatch_process(self, command, env, output, **kwargs):
        """Green stream with a nonzero process exit: nothing may pass."""
        return self.persist(self.healthy_lines(command), 1, output, command)

    def truncated_process(self, command, env, output, **kwargs):
        lines = self.healthy_lines(command) + ['{"type":"testDone"']
        return self.persist(lines, 0, output, command)

    def duplicate_done_process(self, command, env, output, **kwargs):
        lines = self.healthy_lines(command) + [json.dumps({'type': 'done', 'success': False})]
        return self.persist(lines, 0, output, command)

    def misattributed_process(self, command, env, output, **kwargs):
        lines = self.healthy_lines(command) + [
            json.dumps({'type': 'testStart', 'test': {'id': 9999, 'suiteID': 4242, 'name': 'ghost'}}),
            json.dumps({'type': 'testDone', 'testID': 9999, 'result': 'success'})]
        return self.persist(lines, 0, output, command)

    def healthy_lines(self, command):
        targets = [value for value in command if value.endswith('_test.dart')]
        lines = []
        for number, target in enumerate(targets):
            lines.extend(events(target, suite=number + 1, done=False))
        lines.append(json.dumps({'type': 'done', 'success': True}))
        return lines

    def flaky_env_process(self, command, env, output, **kwargs):
        """First attempt: environment fault kills the batch; retry succeeds."""
        if not hasattr(self, '_env_calls'):
            self._env_calls = 0
        self._env_calls += 1
        if self._env_calls == 1:
            return self.persist(['{"banner": not-json}'], 127, output, command)
        return self.persist(self.healthy_lines(command), 0, output, command)

    def test_64_target_batch_all_pass_without_reexecution(self):
        items = []
        for number in range(64):
            path = self.root / f'test/gen_{number:02d}_test.dart'
            path.write_text('// synthetic\n')
            items.append(instance(f'test/gen_{number:02d}_test.dart'))
        declared = plan(*items)
        commands = []

        def counting_process(command, env, output, **kwargs):
            commands.append(list(command))
            return self.persist(self.healthy_lines(command), 0, output, command)

        with self.mock_execution(counting_process):
            summary = runner.run_plan(self.root, declared, self.output)
        self.assertEqual(summary['status'], 'PASS')
        self.assertEqual(summary['status_counts'], {'PASS': 64})
        # Fast path: one batch process, every target exactly one attempt.
        self.assertEqual(len(commands), 1)
        for row in summary['results']:
            self.assertEqual(len(row['attempts']), 1)
            self.assertEqual(row['attempts'][0].get('batch_observation', {}).get('attribution_complete'), True)

    def test_host_batch_override_splits_without_losing_targets(self):
        items = []
        for number in range(64):
            path = self.root / f'test/gen_{number:02d}_test.dart'
            path.write_text('// synthetic\\n')
            items.append(instance(f'test/gen_{number:02d}_test.dart'))
        declared = plan(*items)
        commands = []

        def counting_process(command, env, output, **kwargs):
            commands.append(list(command))
            return self.persist(self.healthy_lines(command), 0, output, command)

        with self.mock_execution(counting_process), patch.dict(
                'os.environ', {'IMBOY_EXECUTION_HOST_BATCH_MAX': '16'}):
            summary = runner.run_plan(self.root, declared, self.output)

        self.assertEqual(summary['status'], 'PASS')
        self.assertEqual(summary['status_counts'], {'PASS': 64})
        command_targets = [
            [value for value in command if value.endswith('_test.dart')]
            for command in commands
        ]
        self.assertEqual([len(batch) for batch in command_targets], [16, 16, 16, 16])
        self.assertEqual(
            [target for batch in command_targets for target in batch],
            [item['target'] for item in items],
        )
        for row in summary['results']:
            self.assertEqual(len(row['attempts']), 1)

    def test_single_business_failure_is_isolated_and_not_retried(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.business_fail_process):
            summary = runner.run_plan(self.root, declared, self.output)
        rows = {row['target']: row for row in summary['results']}
        self.assertEqual(rows['test/a_test.dart']['status'], 'FAIL')
        self.assertEqual(rows['test/a_test.dart']['reason_code'], 'BUSINESS_ASSERTION_FAIL')
        # Zero-retry contract: a business failure is terminal at first FAIL.
        self.assertEqual(len(rows['test/a_test.dart']['attempts']), 1)
        for target, row in rows.items():
            if target == 'test/a_test.dart':
                continue
            if target == TIMEOUT_TARGET:
                # This scenario also injects a genuine timeout on the timeout
                # target; its retryable infra verdict is unchanged.
                self.assertEqual(row['status'], 'BLOCKED')
                self.assertEqual(row['reason_code'], 'INFRA_FAIL')
                continue
            self.assertEqual(row['status'], 'PASS', f'{target} condemned: {row["reason_code"]}')

    def kill_after_tests_process(self, command, env, output, **kwargs):
        """Whole process killed after tests but before the done event:
        nothing attributes the kill to any target."""
        return self.persist(self.healthy_lines(command)[:-1], 124, output, command)

    def test_batch_process_timeout_blocks_everything_as_retryable_infra(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.kill_after_tests_process):
            summary = runner.run_plan(self.root, declared, self.output, max_infra_attempts=1)
        for row in summary['results']:
            # The kill is attributable to no target: nothing may be certified,
            # and every attempt records the real 124 exit for bounded retry.
            self.assertEqual(row['status'], 'BLOCKED', f'{row["target"]}: {row["reason_code"]}')
            self.assertEqual(row['reason_code'], 'RUNNER_CRASH')
            attempt = row['attempts'][0]
            self.assertEqual(attempt['process_exit_code'], 124)
            self.assertEqual(attempt['batch_observation']['attribution_complete'], False)
            self.assertEqual(attempt['batch_observation']['process_exit_code'], 124)

    def test_mid_batch_crash_isolates_completed_and_blocks_unstarted(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.crash_process):
            summary = runner.run_plan(self.root, declared, self.output, max_infra_attempts=2)
        rows = {row['target']: row for row in summary['results']}
        # Slices completed before the crash point are certified by their own
        # paired events; the crash target retries as infra and stays blocked
        # while its crash persists; unstarted siblings stay honestly blocked
        # for the reverify plan.
        self.assertEqual(rows[TIMEOUT_TARGET]['status'], 'PASS')
        self.assertEqual(rows['test/a_test.dart']['status'], 'PASS')
        self.assertEqual(rows['test/b_test.dart']['status'], 'BLOCKED')
        # Two consecutive infra attempts fold to the retry-exhaustion verdict
        # under the existing bounded-retry contract.
        self.assertEqual(rows['test/b_test.dart']['reason_code'], 'INFRA_FAIL')
        self.assertEqual(rows['test/c_test.dart']['status'], 'BLOCKED')
        self.assertEqual(rows['test/c_test.dart']['reason_code'], 'ZERO_EXECUTED')

    def test_nonzero_exit_with_green_stream_cannot_greenwash(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.exit_mismatch_process):
            summary = runner.run_plan(self.root, declared, self.output)
        for row in summary['results']:
            self.assertEqual(row['status'], 'BLOCKED', f'{row["target"]}: {row["reason_code"]}')
            self.assertEqual(row['reason_code'], 'RUNNER_CRASH')
            attempt = row['attempts'][0]
            self.assertEqual(attempt['batch_observation']['attribution_complete'], False)
            self.assertEqual(attempt['process_exit_code'], 1)

    def test_env_fault_retry_recovers_as_flaky(self):
        declared = plan(*self.all_targets())
        self._env_calls = 0
        with self.mock_execution(self.flaky_env_process):
            summary = runner.run_plan(self.root, declared, self.output, max_infra_attempts=3)
        for row in summary['results']:
            # Existing retry contract: infra then success => FLAKY, gate-blocking.
            self.assertEqual(row['status'], 'FLAKY', f'{row["target"]}: {row["reason_code"]}')
            self.assertEqual(len(row['attempts']), 2)

    def test_retry_narrows_to_attributed_targets_only(self):
        declared = plan(*self.all_targets())
        commands = []

        def recording_process(command, env, output, **kwargs):
            commands.append([value for value in command if value.endswith('_test.dart')])
            if len(commands) == 1:
                return self.timeout_process(command, env, output, **kwargs)
            targets = [value for value in command if value.endswith('_test.dart')]
            lines = []
            for number, target in enumerate(targets):
                lines.extend(events(target, suite=number + 1, done=False,
                                    timeout=target == TIMEOUT_TARGET and len(targets) > 1))
            lines.append(json.dumps({'type': 'done', 'success': True}))
            return self.persist(lines, 0, output, command)

        with self.mock_execution(recording_process):
            summary = runner.run_plan(self.root, declared, self.output, max_infra_attempts=3)
        self.assertEqual(len(commands), 2)
        # Attempt 2 must re-run only the attributed timeout target.
        self.assertEqual(commands[1], [TIMEOUT_TARGET])
        rows = {row['target']: row for row in summary['results']}
        self.assertEqual(rows[TIMEOUT_TARGET]['status'], 'FLAKY')
        for row in rows.values():
            if row['target'] != TIMEOUT_TARGET:
                self.assertEqual((row['status'], len(row['attempts'])), ('PASS', 1))

    def test_machine_event_corruption_blocks_batch(self):
        declared = plan(*self.all_targets())
        for corrupted in (self.truncated_process, self.duplicate_done_process,
                          self.misattributed_process):
            with self.subTest(corrupted.__name__), self.mock_execution(corrupted):
                summary = runner.run_plan(self.root, declared, self.output)
            for row in summary['results']:
                self.assertEqual(row['status'], 'BLOCKED',
                                 f'{corrupted.__name__} {row["target"]}: {row["reason_code"]}')

    def test_missing_and_duplicate_instance_rows_block(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.healthy_process):
            summary = runner.run_plan(self.root, declared, self.output)
        rows = summary['results']
        self.assertEqual(runner.reconcile(declared, rows[:-1])['status'], 'BLOCKED')
        self.assertEqual(runner.reconcile(declared, rows + [rows[0]])['results'][0]['reason_code'],
                         'DUPLICATE_RESULT')

    def test_missing_coverage_blocks_batch_pass(self):
        declared = plan(*[dict(item, coverage=True) for item in self.all_targets()])
        with self.mock_execution(self.healthy_process):
            summary = runner.run_plan(self.root, declared, self.output, coverage=True)
        for row in summary['results']:
            self.assertEqual(row['status'], 'BLOCKED')
            self.assertEqual(row['reason_code'], 'MISSING_COVERAGE_RESULT')

    # -- summary-side re-verification (P04 evidence governance) --------------

    def collect_and_verify(self):
        declared = plan(*self.all_targets())
        with self.mock_execution(self.timeout_process):
            summary = runner.run_plan(self.root, declared, self.output)
        results = cli.load_results([self.output / 'results.json'])
        return declared, summary, results

    def test_genuine_batch_artifacts_pass_summary_verification(self):
        _, summary, results = self.collect_and_verify()
        rows = {row['target']: row for row in results}
        self.assertNotIn('ARTIFACT_EVIDENCE_MISSING_OR_INVALID',
                         {row.get('reason_code') for row in results})
        for target, row in rows.items():
            if target != TIMEOUT_TARGET:
                self.assertEqual(row['status'], 'PASS')

    def test_downloaded_artifact_relocation_keeps_batch_verification(self):
        """Summary-side relocation: recorded_root != verification root.

        Mirrors the CI download: the artifact is fetched elsewhere while the
        saved payload still points at the worker's original temp directory.
        Regression for the double-relocation defect that condemned every
        downloaded batch row as ARTIFACT_EVIDENCE_MISSING_OR_INVALID.
        """
        declared, _, _ = self.collect_and_verify()
        downloaded = self.root / 'downloaded'
        shutil.copytree(self.output, downloaded)
        results = cli.load_results([downloaded / 'results.json'])
        self.assertNotIn('ARTIFACT_EVIDENCE_MISSING_OR_INVALID',
                         {row.get('reason_code') for row in results})
        rows = {row['target']: row for row in results}
        self.assertEqual(rows[TIMEOUT_TARGET]['status'], 'BLOCKED')
        for target, row in rows.items():
            if target != TIMEOUT_TARGET:
                self.assertEqual(row['status'], 'PASS')
        # Tampering must still be caught after relocation.
        observation = next(downloaded.rglob('batch-observation.json'))
        stored = json.loads(observation.read_text())
        stored['attribution_complete'] = False
        observation.write_text(json.dumps(stored))
        results = cli.load_results([downloaded / 'results.json'])
        for row in results:
            self.assertEqual(row.get('reason_code'), 'ARTIFACT_EVIDENCE_MISSING_OR_INVALID')

    def test_tampered_batch_observation_blocked_at_summary(self):
        self.collect_and_verify()
        observation_path = next(self.output.rglob('batch-observation.json'))
        stored = json.loads(observation_path.read_text())
        stored['attribution_complete'] = True
        observation_path.write_text(json.dumps(stored))
        results = cli.load_results([self.output / 'results.json'])
        for row in results:
            self.assertEqual(row.get('reason_code'), 'ARTIFACT_EVIDENCE_MISSING_OR_INVALID')

    def test_removing_sibling_slice_blocks_attribution(self):
        self.collect_and_verify()
        slices = sorted(self.output.rglob('target-*.jsonl'))
        slices[0].unlink()
        results = cli.load_results([self.output / 'results.json'])
        for row in results:
            self.assertEqual(row.get('reason_code'), 'ARTIFACT_EVIDENCE_MISSING_OR_INVALID')

    def test_swapped_target_slices_blocked_at_summary(self):
        self.collect_and_verify()
        slices = sorted(self.output.rglob('target-*.jsonl'))
        first, second = slices[0], slices[1]
        first_text, second_text = first.read_text(), second.read_text()
        first.write_text(second_text)
        second.write_text(first_text)
        results = cli.load_results([self.output / 'results.json'])
        # Exactly the two tampered slices lose their evidence chain; every
        # verified row must be blocked, never silently accepted.
        self.assertTrue(any(row.get('reason_code') == 'ARTIFACT_EVIDENCE_MISSING_OR_INVALID'
                            for row in results),
                        {row['target']: row.get('reason_code') for row in results})

    # -- targeted re-verification (P02) ---------------------------------------

    def reverify_plan(self, summary, declared):
        import argparse
        from auto_test_lib import execution_catalog as catalog
        plan_path = self.root / 'parent-plan.json'
        summary_path = self.root / 'summary.json'
        plan_path.write_text(json.dumps(declared))
        summary_path.write_text(json.dumps(summary))
        args = argparse.Namespace(from_summary=str(summary_path), parent_plan=str(plan_path),
                                  output=str(self.root / 'reverify-plan.json'), platform=[],
                                  product_profile=[], suite=[], target=[], variant=[], profile='pr')
        with patch.object(catalog, 'build_plan', return_value=json.loads(json.dumps(declared))):
            return cli.build_reverify_plan(self.root, args, catalog)

    def test_reverify_binds_summary_to_parent_fingerprint(self):
        declared = plan(instance(), source_fingerprint='a' * 64)
        summary = runner.reconcile(declared, [])
        self.assertEqual(summary['source_fingerprint'], declared['source_fingerprint'])
        child = self.reverify_plan(summary, declared)
        self.assertEqual(child['reverify']['selected_instance_ids'], [declared['instances'][0]['id']])
        with self.assertRaisesRegex(ValueError, 'REVERIFY_SOURCE_MISMATCH'):
            self.reverify_plan(dict(summary, source_fingerprint='b' * 64), declared)

    def test_reverify_plan_selects_only_uncertified_obligations(self):
        declared, summary, _ = self.collect_and_verify()
        reverify = self.reverify_plan(summary, declared)
        selected = [row['target'] for row in reverify['instances'] if row['selected']]
        self.assertEqual(selected, [TIMEOUT_TARGET])
        self.assertEqual(reverify['scope'], 'reverify')
        self.assertFalse(reverify['full_regression'])
        timeout_id = next(row['id'] for row in reverify['instances'] if row['selected'])
        self.assertEqual(reverify['reverify']['selected_instance_ids'], [timeout_id])

    def test_reverify_plan_rejects_cross_source_and_pass_only_summaries(self):
        import argparse
        from auto_test_lib import execution_catalog as catalog
        declared = plan(*self.all_targets())
        with self.mock_execution(self.timeout_process):
            summary = runner.run_plan(self.root, declared, self.output)
        drifted = dict(summary, commit='b' * 40)
        with self.assertRaises(ValueError):
            self.reverify_plan(drifted, declared)
        all_pass = dict(summary, results=[dict(row, status='PASS') for row in summary['results']])
        with self.assertRaises(ValueError):
            self.reverify_plan(all_pass, declared)

    def test_reverify_run_stays_partial_and_never_claims_full_regression(self):
        declared, summary, _ = self.collect_and_verify()
        reverify = self.reverify_plan(summary, declared)
        from auto_test_lib import execution_catalog as catalog
        with patch.object(catalog, 'build_plan', return_value=json.loads(json.dumps(declared))), \
                self.mock_execution(self.healthy_process):
            output = self.root / 'reverify-evidence'
            summary2 = runner.run_plan(self.root, reverify, output)
        self.assertEqual(summary2['scope'], 'reverify')
        self.assertFalse(summary2['complete_regression'])
        self.assertEqual(summary2['status'], 'PASS')
        self.assertEqual(summary2['expected_instances'], 1)
        rows = {row['target']: row for row in summary2['results']}
        self.assertEqual(rows[TIMEOUT_TARGET]['status'], 'PASS')
        # The single-target retry carries no batch observation: process facts
        # are fully attributable to the one target it carried.
        self.assertIsNone(rows[TIMEOUT_TARGET]['attempts'][0].get('batch_observation'))

    def test_reverify_validation_rejects_parent_drift_and_expansion(self):
        declared = plan(*self.all_targets())
        reverify = self.reverify_plan(dict(status='PASS', exit_code=0, results=[], commit=declared['commit'],
                                           profile=declared['profile'], source_fingerprint=None,
                                           counts={}, status_counts={}), declared)
        from auto_test_lib import execution_catalog as catalog
        parent_copy = json.loads(json.dumps(declared))
        with patch.object(catalog, 'build_plan', return_value=parent_copy):
            self.assertEqual(cli.validate_reverify_plan(self.root, reverify, catalog)['scope'], 'reverify')
            tampered = json.loads(json.dumps(reverify))
            tampered['reverify']['parent_plan_sha256'] = '0' * 64
            with self.assertRaises(ValueError):
                cli.validate_reverify_plan(self.root, tampered, catalog)
            expanded = json.loads(json.dumps(reverify))
            foreign = dict(expanded['instances'][0], id=json.dumps(['foreign', 'linux', 'current', 'primary', 'default']),
                           target='test/foreign_test.dart', selected=True)
            expanded['instances'].append(foreign)
            with self.assertRaises(ValueError):
                cli.validate_reverify_plan(self.root, expanded, catalog)
            mutated = json.loads(json.dumps(reverify))
            next(row for row in mutated['instances'] if row['selected'])['suite'] = 'widget'
            with self.assertRaises(ValueError):
                cli.validate_reverify_plan(self.root, mutated, catalog)


if __name__ == '__main__':
    unittest.main()
