---
description: Apply one small, safe, behaviour-preserving refactoring.
---

We are now in the Refactor phase of the visual-only UI loop. Run it only after `ui-approve`; the
approved print is the visual contract.

Refactor improves the internal structure of the production code and the acceptance tests without
changing observable behaviour. The primary criterion is the Change Risk Anti-Patterns (CRAP)
score: the refactoring must lower the mean or the max CRAP without raising the other. Apply
exactly one refactoring per invocation.

## Task

- Work from the repository root. Verify that the working tree is clean; if not, list it and stop.
- Read the full text of recent commit messages for the lessons, rationale, and recommendations.
- If the development container is missing, report that and stop.
- Run `docker exec ${PWD##*/}_dev make acceptance`; every test must pass. If any fails, report it and
  stop.
- Run `docker exec ${PWD##*/}_dev make crap` and locate the whole-population report, following
  `refactor-references.md`. If the target is missing, report that and stop. A non-zero exit is a
  normal measurement; read the output. If coverage data is missing, run
  `docker exec ${PWD##*/}_dev make coverage`, retry `make crap` once, and stop if it still fails.
  If no whole-population report exists, report that and stop.
- Record the before mean and max CRAP.
- Identify safe, behaviour-preserving refactoring opportunities in the production code and in
  `tests/test_acceptance_*.py`.
- Use the catalog at https://refactoring.com/catalog/ and the style guide at
  https://islas.dev/guia_de_estilo/.
- Choose the refactoring max-first, with the mean as fallback, following `refactor-references.md`;
  use the ISO 5055 weaknesses and the reference material only to break a tie.
- Prioritize readability, naming, duplication, dead code, and clarity over line count.
- Apply only the single most important refactoring. If no safe refactoring remains, report that
  and stop without writing or committing.
- Never touch `tests/printer/print.py`, fixtures, acceptance tests, the styleguide, or `approved/`.
- Run `docker exec ${PWD##*/}_dev make acceptance` after the refactoring. If any test fails, run
  `git restore .` and report it. Do not try to repair the failed refactoring.
- Run `docker exec ${PWD##*/}_dev make crap` again and locate the whole-population after report.
  If there is no report, or the after mean and max do not satisfy the Pareto rule, run
  `git restore .` and report it.
- Commit the refactoring with the message below.
- Report the commit hash and `git revert <hash>`. Stop.
- A second run applies the next safe refactoring. When none remains, it reports that and stops
  without writing.

## References

Read `~/.config/opencode/refactor-references.md` before acting. It defines the CRAP formula, the
mean/max Pareto rule, the selection rule, and the ISO 5055 practices. Consult the reference
material it lists only when the tie-break rule applies.

## Format

- First line: `♻️🧪 <name from the refactoring catalog>`
- Second line: blank.
- Body paragraphs:
  1. The rationale and how the refactoring improves the code.
  2. How behaviour is preserved.
  3. The before and after mean and max CRAP.
  4. Trade-offs, risks, or limitations.
- Do not use Conventional Commit prefixes. Do not amend, push, or stage unrelated files.
