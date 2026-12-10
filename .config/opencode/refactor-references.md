# Refactor References

Every `*-refactor` command reads this file before acting. The primary criterion is the
Change Risk Anti-Patterns (CRAP) score. A refactoring must lower the mean or the max CRAP
without raising the other. The ISO 5055 practices and the reference material at the end are
secondary: use them only to break a tie between candidates whose estimated effects are equal.

## CRAP

For a function `m`:

```
CRAP(m) = comp(m)^2 * (1 - cov(m))^3 + comp(m)
```

- `comp(m)` is the cyclomatic complexity of `m`.
- `cov(m)` is the fraction of `m`'s executable lines that automated tests execute, from `0`
  to `1`. If a report gives a percentage, divide it by 100.
- `max` is the highest CRAP over the scored functions.
- `mean` is the arithmetic mean CRAP over the scored functions.

CRAP is a heuristic, not a validated quality measure, and it must not become a target: tests
that execute code without checking behavior lower the score without lowering the risk. Use it
to decide where to start and whether a change helped.

A repository's `make crap` gate (for example, the `8` in `check_crap.py`) is a build gate,
not the refactor objective. The refactor commands ignore it: they do not start, stop, or accept
a refactoring because of `8`, and they treat a non-zero `make crap` exit as a normal
measurement when the output is a valid report.

## The mean/max Pareto rule

Measure the whole population before and after. Let the before pair be `(mean_b, max_b)` and
the after pair be `(mean_a, max_a)`. Accept the refactoring only when

```
mean_a <= mean_b and max_a <= max_b
```

and at least one is strictly lower. Otherwise revert it. In other words, accept when both
fall, when `max` falls without raising `mean`, or when `mean` falls without raising `max`.
Reject any change that raises either aggregate, even if it lowers the other.

| Before | After | Decision | Why |
| --- | --- | --- | --- |
| mean 4.0, max 12 | mean 3.8, max 11 | accept | both fall |
| mean 4.0, max 12 | mean 3.6, max 12 | accept | mean falls, max unchanged |
| mean 4.0, max 12 | mean 4.0, max 10 | accept | max falls, mean unchanged |
| mean 4.0, max 12 | mean 3.5, max 12.4 | reject | max rises |
| mean 4.0, max 12 | mean 4.3, max 9 | reject | mean rises |
| mean 4.0, max 12 | mean 4.0, max 12 | reject | nothing improves |

The comparison is aggregate, not per function: an individual function may rise as long as
neither the mean nor the max rises. The max guards the worst function; the mean guards the
average.

A refactoring may change the set of functions (Extract Method adds one, Inline Method removes
one). Both reports must still cover the whole population; the population itself need not be
identical.

## Measuring

1. Run `docker exec ${PWD##*/}_dev make crap`. If the target is missing, report that and stop.
2. A non-zero exit means the repository gate found a function above `8`. Read the output; do not
   treat the exit status as a failure.
3. Find the whole-population report, whether printed by the target or named as a file in its
   output. If no whole-population report exists, report that and stop. Do not guess.
4. If the report is unavailable because coverage data is missing or stale, run `make coverage`
   and retry `make crap` once. If it still fails, report that and stop.
5. Record the before `mean` and `max`. Record the after pair the same way.

## Choosing the refactoring

Apply exactly one refactoring per invocation.

- Max first: target the function with the highest CRAP and choose the refactoring that most
  reduces it.
- Mean fallback: if no safe refactoring can lower the max, target the function whose improvement
  most reduces the mean.
- Prefer readability, naming, duplication, dead code, and clarity over line count.
- If no safe, behavior-preserving refactoring remains, report that and stop without writing or
  committing.

Estimate each candidate's effect on the mean and max before applying it. When two estimates are
indistinguishable in direction and size, treat them as equal and break the tie with the ISO
5055 weaknesses below, then with the reference material at the end.

## After the refactoring

Run the command's test gate first: `make tests` for afk and tdd, `make acceptance` for ui. If it
fails, run `git restore .` and report; do not try to repair the failed refactoring. Then run
`make crap` for the after report. If there is no whole-population after report or the Pareto
rule fails, run `git restore .` and report. Commit only when both pass, and record the before
and after `mean` and `max`.

## ISO 5055 practices

These are secondary. They break a tie between candidate refactorings whose estimated effects on
the mean and max are equal. They come from ISO/IEC 5055:2021 and its identical OMG ASCQM 1.1
text.

When two candidates tie on CRAP, prefer the one with less duplication, lower complexity, fewer
parameters, smaller files, fewer hard-coded literals, and less dynamic code. The thresholds below
define when ISO 5055 counts a weakness; for a tiebreak, less is better even below a threshold.

| Practice | Unit | Rule | CWE |
| --- | --- | --- | --- |
| Unstructured and duplicated code | duplicated block | A duplicated block above 10% of the instructions in the instance is one weakness. Unstructured control flow is counted through high cyclomatic complexity; ISO 5055 has no separate rule. | 1041 |
| High cyclomatic complexity | function or method | Cyclomatic complexity above 20 is one weakness. | 1121 |
| Over-parameterization | function or method | More than 7 parameters is one weakness. | 1064 |
| Excessive component size | source file | A source file above 1,000 lines is one weakness. | 1080 |
| Hard-coded literals | initialization statement | An initialization statement with a banned hard-coded literal is one weakness. Single-digit integers and constants are exempt. A statement with several literals still counts once. | 1051, 1052 |
| Uncontrolled dynamic code | dynamic call | One weakness per call to a known dynamic primitive. This rule is local: ISO 5055 names the practice but measures no rule for it. | none |

The dynamic primitives, by language:

- Python: `eval`, `exec`, `compile`, `__import__`, and `importlib.import_module` with a string.
- R: `eval(parse(...))`, `do.call` with a string function name, and `get` with a string.
- Shell: `eval` and a `source` whose path is built from strings.

For another language, count the analogous call that evaluates or imports code built from
strings.

### Counting

- Count every instance in the files being compared and sum them. Each instance counts once.
- A file that does not exist in the compared set is skipped.
- A clean set has no instances; the total can be zero.
- Use the same file set for both candidates so the comparison is fair.

## References

- Martin Fowler's Refactoring Catalog — https://refactoring.com/catalog/
- Clean Architecture — https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html
- Islas architecture guide — https://islas.dev/guia_de_estilo/arquitectura
- Islas coding style guide — https://islas.dev/guia_de_estilo/STYLEGUIDE
- ISO/IEC 5055:2021 — https://www.iso.org/standard/80623.html
- OMG ASCQM 1.1, the identical free text — https://www.omg.org/spec/ASCQM/1.1/PDF
- CISQ maintainability, the 29 weaknesses — https://www.it-cisq.org/standards/code-quality-standards-maintainability/
- CISQ coding rules, the CWE list — https://www.it-cisq.org/coding-rules/
- Each CWE identifier at `https://cwe.mitre.org/data/definitions/<id>.html`, replacing `<id>` with the identifier.
