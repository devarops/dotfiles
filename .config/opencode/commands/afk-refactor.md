---
description: Apply small, safe refactorings.
---

This command runs in non-interactive mode as part of an automated process. Do not expect or request user input.

We are now in the Refactor phase of Test-Driven Development (TDD).

The Refactor phase improves the internal structure of the code without changing its observable behavior. The primary criterion is the Change Risk Anti-Patterns (CRAP) score: the refactoring must lower the mean or the max CRAP without raising the other.

## Task

- Verify that the working tree is clean: no staged changes, no modified or deleted tracked files, and no untracked files or directories.
- If any uncommitted change exists, output `<error>FAIL: uncommitted changes detected</error>`.
- Read the full text of recent commit messages (not just the first line) to understand the lessons, insights, rationale, and recommendations they contain.
- Run the unit test suite with `docker exec ${PWD##*/}_dev make tests` and confirm that all unit tests pass.
- If any unit test fails, output `<error>FAIL: failing unit tests detected</error>`.
- Run `docker exec ${PWD##*/}_dev make crap` and locate the whole-population report, following `refactor-references.md`. If the target is missing, output `<error>FAIL: make crap target missing</error>` and stop. A non-zero exit is a normal measurement; read the output. If coverage data is missing, run `docker exec ${PWD##*/}_dev make coverage`, retry `make crap` once, and stop if it still fails. If no whole-population report exists, output `<error>FAIL: whole-population CRAP report not found</error>` and stop.
- Record the before mean and max CRAP.
- Analyze the codebase and identify safe, behavior-preserving refactoring opportunities.
- Choose the refactoring max-first, with the mean as fallback, following `refactor-references.md`; use the ISO 5055 weaknesses and the reference material only to break a tie.
- Prioritize refactorings that improve readability, clarity, and maintainability over those that reduce line count.
- Extract duplicated logic into a shared variable, function, or abstraction to eliminate duplication and clarify intent.
- Instead of adding comments, improve naming to better express intent and domain meaning.
- Ensure names within the same scope use a consistent level of abstraction and domain vocabulary.
- Simplify unnecessarily complex or redundant structures.
- Remove dead code, unused variables, or any code not covered by the tests.
- Apply only the single most important refactoring, even if multiple opportunities are identified. If no safe, behavior-preserving refactoring remains, report that and stop without writing or committing.
- Run the unit test suite after applying the refactoring to verify that all unit tests still pass and that no behavior has changed.
- If any unit test fails after a refactoring, undo the changes immediately by running `git restore .`. Do not introduce additional changes to fix a failed refactoring.
- Run `docker exec ${PWD##*/}_dev make crap` again and locate the whole-population after report. If there is no report, or the after mean and max do not satisfy the Pareto rule, undo the changes with `git restore .` and report that the refactoring did not lower CRAP.
- When a refactoring was applied and all unit tests pass and the Pareto rule holds, commit the refactoring changes.

## References

Read `~/.config/opencode/refactor-references.md` before acting. It defines the CRAP formula, the mean/max Pareto rule, the selection rule, and the ISO 5055 practices. Consult the reference material it lists only when the tie-break rule applies.

## Format

- Commit message structure:
  - First line: `♻️🧪 [name from the refactoring catalog]`
    - Example: `♻️🧪 Rename variable`
  - Second line: blank
  - Remaining lines (each as a separate paragraph):
    - Explain the rationale for the refactoring.
    - Explain how it improves the codebase.
    - Explain how it preserves behavior.
    - Explain any trade-offs, risks, or limitations.
    - State the before and after mean and max CRAP.
    - State the single most important lesson or insight from this session that is not already present in the last few commit messages.
- Do not use Conventional Commit prefixes such as `feat:`, `fix:`, or `refactor:`.
