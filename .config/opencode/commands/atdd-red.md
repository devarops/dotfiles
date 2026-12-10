---
description: Write the failing body for the activated empty acceptance test.
---

This command runs non-interactively. Do not request user input.

We are in the acceptance-test Red phase of the ATDD outer loop. `atdd-acceptance` activated one skipped test; the test carries its scenario as a docstring and no body. Write the body that fails for the right reason.

## Task

- Verify a clean working tree: no staged, modified, deleted, or untracked files.
- If any uncommitted change exists, output <error>FAIL: uncommitted changes detected</error> and stop.
- Require at least one test under `tests/test_acceptance_*`; zero tests: output <error>FAIL: acceptance suite not found</error> and stop.
- Read the root `AGENTS.md` and require exactly one public interface from its `Public Interface` section. If none or several are primary, output <error>FAIL: public interface not found or ambiguous</error> and stop.
- Run `docker exec ${PWD##*/}_dev make acceptance` from the repository root. If the container is missing, output <error>FAIL: development container not found</error> and stop. If the target is missing, output <error>FAIL: acceptance not configured</error> and stop.
- Select the first active acceptance test, in file order then definition order, whose body holds only its docstring and no assertion.
- If every active test already has a body, report that no empty test awaits a body and stop without <promise>COMPLETE</promise>; the inner loop owns a failing test and acceptance owns completion.
- Read the test's docstring scenario. It is the criterion.
- When the scenario supersedes a behaviour, retire the old acceptance test: delete it when
  its scenario is gone, or delete only the contradicting assertion so it passes. Never
  rewrite it to the new expectation; the new test carries it.
- Read the full text of the last few commit messages for their lessons and rationale.
- Read the existing tests for conventions and current behavior, not production code.

### Public interface and runner

- Use only black-box sources: `AGENTS.md`, the docstring, README or public docs, and existing tests. If they do not identify the interface calls, inputs, and payloads, output <error>FAIL: public interface details not found</error> and stop.
- The runner is the one behind `make acceptance`. Support pytest, R testthat through `Rscript`, and ShellSpec. Any other runner: output <error>FAIL: unsupported acceptance runner</error> and stop.
- Choose the public-interface client from the declared interface and existing test conventions. Use `TestClient` for FastAPI, `CliRunner` for Typer, testthat for an R interface, or ShellSpec for a shell CLI. If no supported client applies, output <error>FAIL: unsupported public interface</error> and stop.

### Test body

- Keep the file, the node, and the docstring unchanged; write the body beneath the docstring.
- Write the complete acceptance test for the scenario, covering the whole scenario, not a unit step.
- Use relational assertions derived from the scenario prose when exact values are absent. Assert observable states such as equality, inequality, presence, and status.
- Test only through the declared public interface; never import internal modules or call private helpers.
- Create the dedicated fixture under `tests/data/` named `acceptance_<feature>_<test_slug>` when needed.
- Do not write production code. Do not edit the docstring, the skip marker, or another test. The test is already unskipped.

### Validation

- Before writing, the empty test passes because it asserts nothing. After writing, a Red must fail inside the test body.
- Run the test's exact node through the acceptance target.
- If it passes, run `make tests` and `make acceptance`; commit Green only when neither reports a failure.
- A failing test is a valid Red when the failure is an assertion or an interface-absence error inside the test body, such as a missing key, missing attribute, 404, unknown CLI command, or nonzero CLI exit.
- A collection, import, or syntax error is not a valid Red. Output <error>FAIL: acceptance test does not run</error> and stop.
- For a file-level runner, confirm the failure belongs to the new test. A failure in an existing test is not a valid Red.
- After a valid Red, `make tests` must report no failure and `make acceptance` exactly one failing test, the new one. Commit Red only then.
- If `make tests` reports any failure, output <error>FAIL: unit tests failed</error> and stop.
- If `make acceptance` shows any other result, output <error>FAIL: unexpected acceptance result</error> and stop.
- Do not investigate, repair, or commit after an error. Leave the generated files in place for inspection.

### Commit

- Commit the acceptance test body, its fixture, and any retired test together; stage only those files.
- Use `🛑🧪 [brief expected behavior]` for a Red commit.
- Use `✅🧪 [brief behavior]` for a Green commit.
- Write the body as separate paragraphs:
  - `Screens and states:` the screens and states it touches, or `none` without a printer or UI surface.
  - Name the scenario and the public interface.
  - Explain why the test fails under the current system, or why it passes without a production change.
  - Name the retired test and why, when one was retired.
  - Explain why this is an outer-loop acceptance test rather than a unit step.
  - State the single most important lesson not already in the last few commit messages.
- Do not use Conventional Commit prefixes.
- Do not amend, push, or stage unrelated files.
- Report the test file and node, the commit hash, and whether the commit is Red or Green.
