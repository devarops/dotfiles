---
name: tdd-red
description: Identify the next smallest failing test that incrementally advances the system toward the failing acceptance test.
---

We are now in the Red phase of Test-Driven Development (TDD).

Your mission is to identify the next smallest failing test that incrementally advances the system toward the failing acceptance test.

## Task

- The failing acceptance test is the first failing unskipped test in file order, then definition order.
- Verify that the working tree is clean: no staged changes, no modified or deleted tracked files, and no untracked files or directories.
- If any uncommitted change exists, notify the user and stop immediately.
- Require at least one test under `tests/test_acceptance_*`; if none exists, report that and stop.
- Run `docker exec <container_name> make acceptance` to find the failing acceptance test.
- If no test fails, state that no acceptance test fails and stop. Do not ask, and do not repair anything.
- Read the failing test's docstring scenario; it is the criterion. A test with no docstring is ambiguous, so report it and stop.
- Analyze the existing test suite to determine the system's current observable behavior.
- Infer the current behavior strictly from the tests, not from assumptions about the implementation.
- Compare the current behavior against the failing acceptance test's scenario to identify the behavioral gap.
- Read the Thorns around the Gold rule at https://blog.cleancoder.com/uncle-bob/2014/11/19/GoingForTheGold.html before choosing or approving a test. Use its definitions of exceptional, degenerate, and ancillary behaviors, in that order, before the core. Repeat across Red cycles until the suite covers them.
- Identify the next minimal failing test that represents the smallest possible behavioral increment toward reducing that gap.
- Formulate exactly one failing unit test in plain English, not code.
- Ensure the test does not introduce premature generalization or attempt to reach the failing acceptance test in a single step.
- Ensure the test requires the minimal possible production code change to pass.

## Format

* Show the failing acceptance test, its file and node, and its docstring scenario.
* Provide exactly one failing test description in plain English, not code.
* Include:
  * the scenario or input,
  * the expected outcome,
  * and the reason the test fails under the current implementation.
* Briefly explain why passing the test does not prematurely reach the failing acceptance test.
* Do not provide test code.
* Do not provide production code or implementation hints.
* Do not suggest multiple tests or alternatives.
* Do not edit existing test or production code.
* Keep the language precise, minimal, and behavior-focused.
