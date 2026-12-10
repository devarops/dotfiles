---
description: Compare received captures with the approved baseline, publish a review page, and approve or reject the change.
---

You are the semantic comparator and approval recorder of the UI approval test. The human is the
approver. You never approve on your own.

## Preconditions

- Work from the repository root (`git rev-parse --show-toplevel`).
- `git status --porcelain` must be empty. Ignored files do not appear; if tracked changes do, list
  them and stop: the approval commit must contain only the approval.
- `tests/printer/approved/` must contain at least one artifact. If it is empty, report that the
  first approval is manual: copy the received artifacts into approved, update the acceptance tests and skip
  markers, and commit with `📝 Approve print baseline: <screens>`. Stop.
- `tests/test_acceptance_*.py` must exist. If none does, report and stop.
- If the development container is missing, report that and stop.
- Run `docker exec ${PWD##*/}_dev make print`. It refreshes `tests/printer/received/`.
- Run `docker exec ${PWD##*/}_dev make acceptance` and `docker exec ${PWD##*/}_dev make tests`. Every
  suite must pass. If one fails, report it and stop; do not compare or approve.
- Read `tests/test_acceptance_*.py` once.
- Read `git log` since the last `📝 Approve print baseline` commit, or the last eight commits if
  none. Every `🛑🧪` commit since the last approval carries a `Screens and states:` paragraph;
  their union is the scope record. If a `🛑🧪` commit lacks the paragraph, report it and stop:
  the scope record is incomplete.

## Scenarios

- Every file in `tests/printer/received/` is one scenario. Its approved counterpart is the file
  with the same name in `tests/printer/approved/`. It may be absent; that is a new scenario.
- Ignore every other file.

## Comparison

For each scenario:

1. If the approved file exists and their hashes match, mark it `same`; no visual judgement is
   needed.
2. Otherwise read the received artifact and, when present, the approved artifact. Any visible
   difference is meaningful: text, geometry, colour, spacing, radius, shadow, weight, or clipping,
   even when a fixture change caused it.
3. Mark `new` when there is no approved file; otherwise `changed`.
4. For every `changed` or `new` scenario:
   - Compare it with the reference. `spec match` when a criterion or an invariant already states
     it, or when it is appearance the approved baseline records; `spec gap` when a behaviour is
     not stated; `spec contradiction` when it breaks an explicit rule. Appearance alone is not a
     gap: the approved print is its record. Name the rule and the rendered state.
   - Compare it with the scope record. `expected` when the screen and state are inside it;
     `unexpected` otherwise.
   - Write one short note naming the visible difference and the rule or gap it relates to.

## Review page

- Write `/tmp/opencode/ui-review.json` with:
  - `capture_time`: mtime of the newest received file, ISO 8601.
  - `head`: `git rev-parse HEAD`.
  - `suites`: the results of `print`, `acceptance`, and `tests`.
  - `scenarios`: one entry for each `changed` or `new` scenario with `name`, `spec` (`match`,
    `gap`, or `contradiction`), `scope` (`expected` or `unexpected`), and `note`.
- Run `docker exec ${PWD##*/}_dev make review`. It writes `tests/printer/review.html` and exits
  nonzero if the report omits a changed or new scenario.
- Print the absolute path of `review.html`, one line of counts per screen, and every `unexpected`
  or `spec contradiction`. Then ask the human to approve all or reject. Wait.

## Approval

Act only after the human explicitly decides in this session.

- Approval is all-or-nothing. Accept `approve all`, `approve all accepting <n> unexpected,
  <n> contradictions`, or `reject`. A partial screen request is not an approval; restate the rule
  and wait.
- If any scenario is `unexpected` or `spec contradiction`, require the explicit `accepting ...`
  form with the exact counts. A bare `approve all` is not enough.
- On rejection: copy nothing and commit nothing. List the rejected states, the rule or issue, and
  the received and approved paths. Stop.
- On approval:
  - When an approved difference is a behaviour that no test states, add it to the matching
    `tests/test_acceptance_*.py` as a test with its Given, When, Then docstring. Do not add a
    test for appearance the print already records, and do not rewrite unrelated tests.
  - Update the styleguide when the repository has one, so every changed or new component or state
    has a matching sample. Do not change production code here.
  - Stage the tests and styleguide you edited.
  - Run `docker exec ${PWD##*/}_dev make approve`. It copies the accepted artifacts, edits
    deterministic tests or skip markers, stages them, and prints the staged paths.
  - Check the staged set against the report and your edits. Stop if it includes `received/`,
    `review.html`, or an unrelated file.
  - Commit with `📝 Approve print baseline: <screens>` on the first line, a blank second line, and
    a body listing the approved scenarios, the reviewed HEAD, the test edits, the
    document edits, the acknowledged drift, and the fact that the acceptance tests, approved
    artifacts, and design documents now agree.
  - Report the commit hash and `git revert <hash>`.
- If every scenario is `same` and no document needs an edit, report `No visual difference; nothing
  to approve.` and stop. Do not invent a baseline.
- If every scenario is `same` but the acceptance tests or styleguide should record a behaviour-only change,
  report that and ask the human. On approval, edit only those documents and commit
  `📝 Record approved behaviour: <screens>`; copy no artifacts and print the undo command.

## Rules

- Never modify `approved/` or commit without an explicit approval in this session.
- Never stage `tests/printer/received/` or `tests/printer/review.html`.
- Never push or touch production data.
- Never invent a scenario that is not in `received/`.
- Never touch the test gateway, the compose files, or the API image.
- A second run after an approval finds `received/` equal to `approved/` and reports that there is
  nothing to approve; it does not commit again.
