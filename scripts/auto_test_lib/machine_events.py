"""Parse ``flutter test --machine`` JSONL output into a trusted result.

Source of truth for the rules implemented here:
- docs/plans/2026-09-18-auto-test-framework-hardening-plan.md, Step 3 and
  section 4 (status / exit-code / evidence contract);
- test/tooling/auto_test/fixtures/interfaces/wave1_contracts.json,
  node ``machine_event_parser``.

Key invariants (mirrored from the contract):
- ``executed`` counts only non-hidden business ``testDone`` events (suite
  loaders are excluded even when a failed loader is visible); a ``testDone`` with
  ``result == "skipped"`` counts into both ``executed`` and ``skipped``.
- ``executed == 0`` can never map to PASS, regardless of process exit code.
- A business assertion failure (``error`` with ``isFailure == true`` or a
  ``testDone`` with ``result == "failure"``) maps to FAIL /
  BUSINESS_ASSERTION_FAIL (failure_class=business, zero retry upstream).
- A retryable infrastructure failure (``error`` with ``isFailure == false``
  whose message matches the infra pattern) maps to BLOCKED / INFRA_FAIL
  (failure_class=infra).
- A structurally identified loader that cannot launch its browser maps to
  BLOCKED / ENV_MISSING, without retrying an unchanged environment. Other
  non-infrastructure loader errors remain FAIL / TEST_ERROR; loaders never
  invent business cases.
- No visible ``testDone`` and no ``done`` event means the runner died
  before/at loading: BLOCKED / RUNNER_CRASH (failure_class=infra).
- Lines that fail JSON parsing are skipped and counted in
  ``malformed_lines``; unknown event types (e.g. ``type=comment``) are
  ignored silently.

Batch scope (``batch_scope=True``) parses one target's attributed stream from a
multi-target batch process. Batch-level observations (``start``/``done`` and
unattributed ``error`` events) belong to the batch receipt, never to each
target, so they are excluded from the stream by ``split_batch_machine_events``.
Completion is therefore judged by event pairing (``unterminated_tests``)
instead of the process ``done`` event, and the process exit code is adjudicated
at batch level (``parse_batch_observation``), not per target. Single-target
semantics are unchanged.

Python 3.9 stdlib only.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass, field
from typing import Any, Dict, List, Optional, Sequence

#: Oracle marker on ``print`` events ("oracle:" / "oracle " / "oracle\t").
ORACLE_PRINT_RE = re.compile(r"oracle[:\s]")

#: Assertion-oracle marker searched in error messages and stack traces.
ORACLE_ERROR_MARKER = "expect("

#: Messages that classify a non-failure error as retryable infrastructure.
INFRA_MESSAGE_RE = re.compile(
    r"Timeout|transport|connection|adb|dart vm service", re.IGNORECASE
)

#: testDone results counted as failures.
FAILED_RESULTS = ("failure", "error")


@dataclass
class FirstFailure:
    """First failing evidence found in the event stream (if any)."""

    test_id: Optional[int] = None
    name: Optional[str] = None
    message: Optional[str] = None
    is_failure: Optional[bool] = None

    def to_dict(self) -> Dict[str, Any]:
        return {
            "test_id": self.test_id,
            "name": self.name,
            "message": self.message,
            "is_failure": self.is_failure,
        }


@dataclass
class ParsedResult:
    """Structured outcome of one ``flutter test --machine`` process run."""

    test_status: str = "BLOCKED"
    executed: int = 0
    skipped: int = 0
    failed: int = 0
    oracle_count: int = 0
    reason_code: str = "NONE"
    failure_class: str = "unknown"
    first_failure: FirstFailure = field(default_factory=FirstFailure)
    malformed_lines: int = 0
    done_event_seen: bool = False
    process_exit_code: Optional[int] = None
    invalid_events: int = 0
    unterminated_tests: int = 0

    @property
    def actually_run(self) -> int:
        """Completed visible cases excluding skips; executed includes skips."""
        return max(0, self.executed - self.skipped)

    @property
    def passed(self) -> int:
        return max(0, self.actually_run - self.failed)

    def to_dict(self) -> Dict[str, Any]:
        """Serializable view used by result.classify_attempts and evidence."""
        return {
            "test_status": self.test_status,
            "executed": self.executed,
            "skipped": self.skipped,
            "failed": self.failed,
            "oracle_count": self.oracle_count,
            "reason_code": self.reason_code,
            "failure_class": self.failure_class,
            "first_failure": self.first_failure.to_dict(),
            "malformed_lines": self.malformed_lines,
            "done_event_seen": self.done_event_seen,
            "process_exit_code": self.process_exit_code,
            "invalid_events": self.invalid_events,
            "unterminated_tests": self.unterminated_tests,
            "passed": self.passed,
            "actually_run": self.actually_run,
        }


def _as_int(value: Any) -> Optional[int]:
    if isinstance(value, bool):
        return None
    if isinstance(value, int):
        return value
    return None


def parse_machine_events(
    lines: Sequence[str],
    process_exit_code: Optional[int] = None,
    process_stderr_tail: Optional[str] = None,
    batch_scope: bool = False,
) -> ParsedResult:
    """Parse machine-event lines (one JSON object per line) into ParsedResult.

    Events establish which cases ran; process exit is an additional veto.
    A successful event stream cannot hide a nonzero process exit. Omitting
    the exit code is supported for offline event inspection; execution
    reconciliers must require the actual process receipt before accepting PASS.

    With ``batch_scope=True`` the stream is one target's slice of a multi-target
    batch process: the batch-level ``done`` event never appears here, so
    completion is judged by ``testStart``/``testDone`` pairing and the caller
    must pass no process exit code (it is adjudicated by
    ``parse_batch_observation`` on the batch receipt).
    """
    executed = 0
    skipped = 0
    failed = 0
    oracle_count = 0
    malformed_lines = 0
    done_event_seen = False
    interrupted = False
    invalid_events = 0
    unknown_error = False
    run_failed = False
    terminal_ids = set()
    business_fail = False
    infra_fail = False
    first_failure = FirstFailure()
    test_names: Dict[int, str] = {}
    suite_paths: Dict[int, str] = {}
    loader_paths: Dict[int, str] = {}
    loader_failures = set()
    browser_launch_failures = set()
    infra_loader_failures = set()

    def record_first_failure(
        test_id: Optional[int],
        message: Optional[str],
        is_failure: Optional[bool],
    ) -> None:
        # Keeps the earliest failing evidence in stream order.
        if first_failure.test_id is not None or first_failure.message is not None:
            return
        first_failure.test_id = test_id
        first_failure.name = test_names.get(test_id) if test_id is not None else None
        first_failure.message = message
        first_failure.is_failure = is_failure

    for raw in lines:
        if not isinstance(raw, str):
            malformed_lines += 1
            continue
        text = raw.strip()
        if not text:
            continue
        try:
            event = json.loads(text)
        except (ValueError, TypeError):
            malformed_lines += 1
            if text.startswith("{"):
                invalid_events += 1
            continue
        if not isinstance(event, dict):
            malformed_lines += 1
            continue

        etype = event.get("type")
        if etype == "suite":
            suite = event.get("suite")
            if isinstance(suite, dict):
                suite_id = _as_int(suite.get("id"))
                path = suite.get("path")
                if suite_id is not None and isinstance(path, str) and path:
                    suite_paths[suite_id] = path
        elif etype == "testStart":
            test = event.get("test")
            if isinstance(test, dict):
                test_id = _as_int(test.get("id"))
                if test_id is not None:
                    name = test.get("name")
                    test_names[test_id] = name if isinstance(name, str) else ""
                    path = suite_paths.get(_as_int(test.get("suiteID")))
                    # test_core's JSON reporter gives LoadSuite an empty
                    # group list and no source location. A business test may
                    # be named "loading ...", so its name alone is insufficient.
                    if (path and name == f"loading {path}"
                            and test.get("groupIDs") == []
                            and all(test.get(key) is None
                                    for key in ("line", "column", "url"))):
                        loader_paths[test_id] = path
        elif etype == "testDone":
            test_id = _as_int(event.get("testID"))
            if test_id is None or test_id in terminal_ids:
                invalid_events += 1
                continue
            terminal_ids.add(test_id)
            result = event.get("result")
            if test_id in loader_paths:
                if result not in ("success", "skipped", *FAILED_RESULTS):
                    invalid_events += 1
                if result in FAILED_RESULTS:
                    loader_failures.add(test_id)
                    record_first_failure(test_id, None, None)
                continue
            if bool(event.get("hidden", False)):
                continue  # hidden loading pseudo-tests never count
            executed += 1
            if result not in ("success", "skipped", *FAILED_RESULTS):
                invalid_events += 1
            # test_core reports skipped tests as result=success for protocol
            # compatibility; the separate skipped flag is authoritative.
            if result in FAILED_RESULTS:
                failed += 1
                if result == "failure":
                    business_fail = True
                record_first_failure(_as_int(event.get("testID")), None, None)
            elif event.get("skipped") is True or result == "skipped":
                skipped += 1
        elif etype == "print":
            message = event.get("message")
            if isinstance(message, str) and ORACLE_PRINT_RE.search(message):
                oracle_count += 1
        elif etype == "error":
            # Flutter's reporter uses "error"; existing framework adapters use
            # "message". Keep the native text when present, falling back only
            # when it is absent or unusable. Verdict rules below stay shared.
            message = event.get("error")
            if not isinstance(message, str) or not message.strip():
                message = event.get("message")
            stack = event.get("stackTrace")
            message_text = message if isinstance(message, str) else ""
            stack_text = stack if isinstance(stack, str) else ""
            if ORACLE_ERROR_MARKER in message_text or ORACLE_ERROR_MARKER in stack_text:
                oracle_count += 1
            is_failure = event.get("isFailure")
            test_id = _as_int(event.get("testID"))
            if is_failure is True:
                business_fail = True
            elif test_id in loader_paths:
                prefix = (f'Failed to load "{loader_paths[test_id]}": '
                          'Failed to launch browser.')
                if is_failure is False and message_text.startswith(prefix):
                    browser_launch_failures.add(test_id)
                elif is_failure is False and INFRA_MESSAGE_RE.search(message_text):
                    infra_loader_failures.add(test_id)
                    infra_fail = True
                else:
                    loader_failures.add(test_id)
                    unknown_error = True
            elif is_failure is False and INFRA_MESSAGE_RE.search(message_text):
                infra_fail = True
            else:
                unknown_error = True
            record_first_failure(
                test_id,
                message_text or None,
                is_failure if isinstance(is_failure, bool) else None,
            )
        elif etype == "done":
            if done_event_seen:
                invalid_events += 1
            done_event_seen = True
            if event.get("success") is False:
                run_failed = True
            elif event.get("success") is not True:
                interrupted = True
        # start and unknown types (e.g. type=comment) are ignored.

    unterminated_tests = len(set(test_names) - terminal_ids)
    if not batch_scope:
        # Single-target streams keep folding unpaired starts into invalid
        # events; batch-scope streams surface them as a dedicated signal
        # because their process-level ``done`` event lives in the batch
        # receipt, not in the target slice.
        invalid_events += unterminated_tests

    # reason_code decision order (see Step 3 contract); statuses map from §4.1.
    # In batch scope the process-level ``done`` event lives in the batch
    # receipt, so "missing done" never fires here; completion is judged by
    # ``testStart``/``testDone`` pairing instead.
    runner_died = interrupted or not done_event_seen
    if business_fail:
        # Assertions remain terminal even if the runner subsequently crashes;
        # otherwise an assertion could be retried as an infrastructure fault.
        reason_code = "BUSINESS_ASSERTION_FAIL"
        failure_class = "business"
        test_status = "FAIL"
    elif batch_scope and unterminated_tests:
        # The attributed slice ends mid-test: the target's own observation is
        # truncated (the process died inside it), so this target cannot be
        # certified; retryable infrastructure, never a silent pass.
        reason_code = "RUNNER_CRASH"
        failure_class = "infra"
        test_status = "BLOCKED"
    elif runner_died and not batch_scope:
        reason_code = "RUNNER_CRASH"
        failure_class = "infra"
        test_status = "BLOCKED"
    elif (loader_failures - browser_launch_failures - infra_loader_failures
          or (browser_launch_failures and (unknown_error or failed))):
        reason_code = "TEST_ERROR"
        failure_class = "unknown"
        test_status = "FAIL"
    elif browser_launch_failures:
        reason_code = "INVALID_MACHINE_EVENTS" if invalid_events else "ENV_MISSING"
        # Only failure_class=infra is retryable in the existing runner/result
        # contract. A missing browser environment needs preparation, not retry.
        failure_class = "unknown"
        test_status = "BLOCKED"
    elif infra_loader_failures:
        reason_code = "INVALID_MACHINE_EVENTS" if invalid_events else "INFRA_FAIL"
        failure_class = "unknown" if invalid_events else "infra"
        test_status = "BLOCKED"
    elif executed > 0 and skipped == executed:
        reason_code = "ALL_SKIPPED"
        failure_class = "unknown"
        test_status = "BLOCKED"
    elif executed == 0:
        reason_code = "ZERO_EXECUTED"
        failure_class = "unknown"
        test_status = "BLOCKED"
    elif invalid_events:
        reason_code = "INVALID_MACHINE_EVENTS"
        failure_class = "unknown"
        test_status = "BLOCKED"
    elif infra_fail:
        reason_code = "INFRA_FAIL"
        failure_class = "infra"
        test_status = "BLOCKED"
    elif unknown_error:
        reason_code = "TEST_ERROR"
        failure_class = "unknown"
        test_status = "FAIL"
    elif failed > 0 or run_failed:
        # Failing testDone without a recognisable business/infra marker:
        # still a terminal failure, class unknown (never PASS, never silent).
        reason_code = "BUSINESS_ASSERTION_FAIL" if failed else "RUNNER_REPORTED_FAILURE"
        failure_class = "unknown"
        test_status = "FAIL"
    elif process_exit_code is not None and process_exit_code != 0:
        reason_code = "PROCESS_EXIT_NONZERO"
        failure_class = "infra"
        test_status = "BLOCKED"
    elif skipped > 0:
        reason_code = "UNEXPECTED_SKIP"
        failure_class = "unknown"
        test_status = "PASS_WITH_SKIPS"
    else:
        reason_code = "NONE"
        failure_class = "unknown"
        test_status = "PASS"

    return ParsedResult(
        test_status=test_status,
        executed=executed,
        skipped=skipped,
        failed=failed,
        oracle_count=oracle_count,
        reason_code=reason_code,
        failure_class=failure_class,
        first_failure=first_failure,
        malformed_lines=malformed_lines,
        done_event_seen=done_event_seen,
        process_exit_code=process_exit_code,
        invalid_events=invalid_events,
        unterminated_tests=unterminated_tests,
    )


@dataclass
class BatchObservation:
    """Process-level observations of one multi-target batch execution.

    These facts belong to the batch receipt: they describe the process that
    carried the targets, never any individual target. ``attributed_failure_targets``
    and ``attribution_complete`` are filled by the execution runner after
    parsing every target slice; both are re-derivable from saved evidence, so
    the summary side can recompute them instead of trusting status fields.
    """

    process_exit_code: Optional[int] = None
    done_event_seen: bool = False
    done_success: Optional[bool] = None
    interrupted: bool = False
    unattributed_error_count: int = 0
    unattributed_test_events: int = 0
    malformed_lines: int = 0
    attributed_failure_targets: Optional[List[str]] = None
    attribution_complete: Optional[bool] = None

    @property
    def dirty(self) -> bool:
        """True when the process needs a target-level attribution account."""
        return bool(
            (self.process_exit_code is not None and self.process_exit_code != 0)
            or not self.done_event_seen
            or self.done_success is not True
            or self.interrupted
            or self.unattributed_error_count
            or self.unattributed_test_events
            or self.malformed_lines
        )

    def to_dict(self) -> Dict[str, Any]:
        return {
            "process_exit_code": self.process_exit_code,
            "done_event_seen": self.done_event_seen,
            "done_success": self.done_success,
            "interrupted": self.interrupted,
            "unattributed_error_count": self.unattributed_error_count,
            "unattributed_test_events": self.unattributed_test_events,
            "malformed_lines": self.malformed_lines,
            "attributed_failure_targets": self.attributed_failure_targets,
            "attribution_complete": self.attribution_complete,
        }


def parse_batch_observation(
    lines: Sequence[str],
    process_exit_code: Optional[int] = None,
) -> BatchObservation:
    """Parse the batch-level (unattributed) slice of one batch process.

    ``lines`` are the events ``split_batch_machine_events`` could not attribute
    to a single target: ``start``, ``done``, stray ``error`` events and any
    visible test events without a known suite. They are evidence about the
    process, and a dirty process is only excused when attributed target-level
    failures explain it (checked by the execution runner and re-verified by
    the summary side).
    """
    observation = BatchObservation(process_exit_code=process_exit_code)
    test_starts: set = set()
    for raw in lines:
        if not isinstance(raw, str):
            observation.malformed_lines += 1
            continue
        text = raw.strip()
        if not text:
            continue
        try:
            event = json.loads(text)
        except (ValueError, TypeError):
            observation.malformed_lines += 1
            continue
        if not isinstance(event, dict):
            observation.malformed_lines += 1
            continue
        etype = event.get("type")
        if etype == "done":
            if observation.done_event_seen:
                observation.unattributed_error_count += 1
            observation.done_event_seen = True
            if event.get("success") is False:
                observation.done_success = False
            elif event.get("success") is not True:
                observation.interrupted = True
            else:
                observation.done_success = True
        elif etype == "error":
            observation.unattributed_error_count += 1
        elif etype in ("testStart",):
            test_starts.add(event.get("test", {}).get("id") if isinstance(event.get("test"), dict) else None)
            observation.unattributed_test_events += 1
        elif etype in ("testDone",):
            test_id = event.get("testID")
            observation.unattributed_test_events += 1
            if test_id in test_starts:
                test_starts.discard(test_id)
    # Started-but-unterminated unattributed tests cannot certify anything;
    # they count as both unattributed events and process anomalies.
    if test_starts:
        observation.unattributed_error_count += len(test_starts)
    return observation
