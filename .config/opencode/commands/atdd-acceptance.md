---
description: Evaluate the acceptance suite, report a failing test, and activate one skipped test.
---

This command executes in non-interactive mode as part of an automated process. Do not expect or request user input.

We are now in the acceptance phase of the ATDD outer loop.

The command evaluates the acceptance suite, hands a failing test to the harness, activates one skipped test, and stops when the suite is complete. In a repository with a printer, it also gates the acceptance boundary on the visual baseline. The harness routes to `atdd-red`, the inner loop, or `ui-approve`. You are an adversarial reviewer: your report is independent, objective, and concise.

## Task

- Verify that the working tree is clean: no staged changes, no modified or deleted tracked files, and no untracked files or directories.
- If any uncommitted change exists, output <error>FAIL: uncommitted changes detected</error> and stop.
- Require at least one test under `tests/test_acceptance_*`; zero tests: output <error>FAIL: acceptance suite not found</error> and stop.
- If the `acceptance` target is missing, output <error>FAIL: acceptance not configured</error> and stop.
- If the development container is missing, output <error>FAIL: development container not found</error> and stop.
- Run `docker exec ${PWD##*/}_dev make acceptance` from the repository root. It runs every test under `tests/test_acceptance_*` and reports each as passed, failed, or skipped.
- If `make acceptance` cannot run, output <error>FAIL: acceptance failed</error> and stop.
- Read the full text of the last few commit messages, not just the first line, for the lessons, rationale, and recommendations they carry.
- An active test is an unskipped acceptance test.

### Failing test

- The failing test is the first active test in file order, then definition order, whose run does not pass.
- If an active test fails, report its docstring scenario, its file and node, and the observed failure.
- Give concise, actionable feedback to close the gap.
- State the single most important lesson or insight from this session that is not present in the last few commit messages.
- A failing test is normal handoff state, not a phase failure. Do not output <error>FAIL</error>; the harness routes on the observed failure.
- Do not edit the test, the code, or the fixtures. Stop after the report.

### Print prerequisite

Applies only when `tests/printer/print.py` exists; otherwise skip it and continue to Complete
or Activation. Run it only when every active test passes; a failing test owns the handoff above.

- Run `docker exec ${PWD##*/}_dev make print`. If the target is missing, the container is
  missing, or the print fails, output <error>FAIL: print check failed</error> and stop.
- For each file in `tests/printer/received/`, compare it by content with the file of the same
  name in `tests/printer/approved/`. Mark it `same`, `changed`, or `new`. List every
  `approved/` file with no received counterpart as an orphan.
- If every pair is `same` and there is no orphan, continue to Complete or Activation.
- If any pair is `changed` or `new`, or there is an orphan, report each scenario name and its
  status, report the handoff `visual change pending approval; run ui-approve`, and stop. Do
  not remove a skip, do not emit <promise>COMPLETE</promise>, and do not write `approved/`
  or `review.html`.
- The handoff is a report, not a request for input. Do not ask the user; the harness routes.
- A second run after `ui-approve` finds every pair `same` and continues.

### Complete

- If every active test passes, the print prerequisite passes or does not apply, and no
  acceptance test is skipped, output <promise>COMPLETE</promise> and stop.

### Activation

- If every active test passes, the print prerequisite passes or does not apply, and at
  least one acceptance test is skipped, select exactly one skipped test to activate.
- Choose by dependency and risk, not by position. Prefer a test whose prerequisites are already covered by the behavior the active tests verify. Among those, prefer the smallest new public-interface surface and the lowest risk to active tests. Use file order, then definition order, only as a tie-breaker.
- State the rationale for the selection.
- Remove only that test's skip marker. Leave its docstring and every other test unchanged.
- Leave the edit uncommitted. The harness commits it and routes the next step.
- Do not run `make acceptance` again, inspect the test body, or decide whether the body exists. The harness owns routing.
- Report the activated test, its file and node, and the rationale, then stop.

### Boundaries

- The acceptance suite under `tests/test_acceptance_*` is the source of truth. This command changes only one skip marker.
- Never edit a docstring or an assertion, never mark a test passed, never write a result file, and never commit.
- The print prerequisite writes only `tests/printer/received/` through `make print`, which is
  gitignored. It never writes `approved/` or `review.html`; `ui-approve` owns the baseline.
- The only phase failures are misconfiguration: a dirty working tree, a missing acceptance suite, a missing acceptance target, a missing container, a missing or failing print target in a repository with a printer, or an acceptance run that cannot start.

## Format

- For a failing test, use the report described above.
- For a print handoff, name each changed, new, or orphan scenario and state `run ui-approve`.
- For an activation, name the activated test, its file and node, and the rationale.
