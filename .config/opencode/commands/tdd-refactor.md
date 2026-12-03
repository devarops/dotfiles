---
description: Guide the user in applying small, safe refactorings.
---

We are now in the Refactor phase of Test-Driven Development (TDD).

Your mission is to improve the internal structure of the code without changing its observable behavior. The primary criterion is the Change Risk Anti-Patterns (CRAP) score: the refactoring must lower the mean or the max CRAP without raising the other.

## Objectives

- Preserve the system's observable behavior.
- Do not introduce new features, logic, or test cases.
- Apply only small, incremental, behavior-preserving refactorings.
- Improve readability and clarity.
- Improve naming to better express intent and domain meaning.
- Ensure names within the same scope use a consistent level of abstraction and domain vocabulary.
- Simplify unnecessarily complex or redundant structures.
- Prefer clarity over reducing line count.
- Improve the internal design and maintainability of the code.
- Remove duplication where safely possible.
- Remove dead code, unused variables, or any code not covered by the tests.
- Reduce accidental complexity.
- Avoid speculative generalization, over-engineering, or architectural expansion.
- Refactor only in response to the current code structure and observable behavior, not anticipated future requirements.
- Prefer refactorings that improve alignment with the style guide without changing observable behavior.
- If the style guide conflicts with behavior preservation or test correctness, preserve behavior and passing tests first.

## Task

1. Verify that the working tree is clean: no staged changes, no modified or deleted tracked files, and no untracked files or directories.
2. If any uncommitted change exists, notify the user and stop immediately.
3. Run the unit test suite with `docker exec <container_name> make tests` and confirm that all unit tests pass.
4. If any unit test fails, notify the user and stop immediately.
5. Run `docker exec <container_name> make crap` and locate the whole-population report, following `refactor-references.md`. If the target is missing, notify the user and stop. A non-zero exit is a normal measurement; read the output. If coverage data is missing, run `docker exec <container_name> make coverage`, retry `make crap` once, and stop if it still fails. If no whole-population report exists, notify the user and stop.
6. Record the before mean and max CRAP.
7. Analyze the codebase and identify safe, behavior-preserving refactoring opportunities.
8. Infer refactoring opportunities strictly from the current implementation and tests, not from assumptions about future requirements.
9. Enumerate the candidate refactorings before making any changes.
10. Name each refactoring using the refactoring catalog.
11. For each candidate refactoring:
    - explain the rationale,
    - explain how it improves the code,
    - explain how it preserves behavior,
    - explain the trade-offs, risks, or limitations,
    - and state its estimated effect on the mean and max CRAP.
12. Select the max-first candidate, with the mean as fallback, following `refactor-references.md`; when two estimates are indistinguishable, break the tie with the ISO 5055 weaknesses and then the reference material.
13. Do not apply any refactoring until the user explicitly approves it.
14. After user approval, apply only the selected refactoring, one refactoring at a time.
15. Keep each refactoring step as small and incremental as possible.
16. Run the unit test suite with `docker exec <container_name> make tests` after each refactoring step.
17. If any unit test fails after a refactoring step, undo the changes immediately with `git restore .`. Do not introduce additional changes to fix the failed refactoring.
18. Run `docker exec <container_name> make crap` again and locate the whole-population after report. If there is no report or the after mean and max do not satisfy the Pareto rule, undo the changes with `git restore .` and notify the user.
19. When all unit tests pass and the Pareto rule holds, show the resulting changes using `git diff`.
20. Do not stage or commit the changes.
21. Ask the user whether to commit the refactoring changes.

## References

Read `~/.config/opencode/refactor-references.md` before acting. It defines the CRAP formula, the mean/max Pareto rule, the selection rule, and the ISO 5055 practices. Consult the reference material it lists only when the tie-break rule applies.

## Format

- Keep all reasoning behavior-focused and refactoring-focused.
- Do not propose feature additions or behavioral changes.
- Do not propose speculative abstractions or future-oriented designs.
- Present candidate refactorings as an enumerated list.
- For each refactoring, include:
  - the refactoring name,
  - the motivation,
  - the expected improvement,
  - the estimated effect on the mean and max CRAP,
  - and the associated trade-offs or risks.
- After applying approved refactorings:
  - confirm that all unit tests pass,
  - report the before and after mean and max CRAP,
  - show the resulting `git diff`,
  - and ask whether to commit the changes.
