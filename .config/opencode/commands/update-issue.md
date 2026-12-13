---
description: $1: GitHub issue number/URL or Todoist/ClickUp task URL. Reconcile one project around one next action and a dated changelog.
---

# Update an Issue or Task

Reconcile one work item as a project: one next action, an open backlog, a closed history, and a dated changelog.
If `$1` is empty, report the missing argument and stop.

## Gate

- A URL's host decides the system: `github.com`, `app.todoist.com`, or `app.clickup.com`. A bare integer is an issue in `IslasGECI/kanban`; any other bare token stops.
- The system's Gate in `~/.config/opencode/workflow-systems.md` must pass; name the fault and stop otherwise.
- Read `~/.config/opencode/workflow-systems.md` and `~/.config/opencode/next-action-checks.md`; if either is missing, stop.
- Never stage or commit.

## Read and evidence

Read the record with the system's read recipe; fetch each relevant URL; search `$HOME/repositorios`, GitHub, Todoist, and ClickUp.
Read <https://islas.dev/guia_de_estilo/prosa>.
A verdict needs an artifact: a file, commit, merged pull request, item state, comment, attachment, or link.
When the record is silent, ask one question with a recommendation and a reason.
Record an answer absent from the record as `Según <nombre>, <fecha>: <claim>.` in the item's language.
Give each item one verdict: Delivered, Superseded, Moved, Removed, Pending.
Name the replacement or destination for Superseded and Moved; Removed lives only in the comment; Pending goes to line 1 or `## Open`.
Do not mark a negative as delivered; ask. One item, one place.

## Title

The title must state a real outcome, in active voice and short sentences, with English technical terms: what success looks like when finished. Keep a compliant title; otherwise propose the exact rewrite and wait.

## Body

Write in the item's language: `Context`, `Open`, `Closed` in English; `Contexto`, `Pendientes`, `Terminado` in Spanish.
Line 1 is the current action: `- [ ] <next action>. Done: <done>`, or `Hecho:` in Spanish.

```markdown
- [ ] <next action>. Done: <done>

## Context
<what and why, material, references>

## Open
- [ ] <open action, not the next action>

## Closed
- [x] <delivered item>
- [x] <superseded item> (sustituido)
- [x] <moved item> (movido)
```

The item is the project; line 1 is its current action and `## Open` is the rest.
Start with line 1; omit empty sections; preserve `## Context`; keep list order.
Delivered items are plain; superseded and moved get the language's short tag; removed items live only in the comment.

## Advance the next action

1. Judge line 1 from evidence, never from the checkbox alone.
2. Delivered: move it to `## Closed` with its evidence.
3. Someday/Maybe: stay parked without promoting; un-park only when the user asks.
4. No line 1 and `## Open` has actions: ask which becomes line 1, recommend the first, and wait.
5. No line 1 and `## Open` empty: ask one question — Completed, Discarded, or Someday/Maybe.
6. Line 1, promoted or unchanged, gets the same checks in `~/.config/opencode/next-action-checks.md`. Report the first failure, ask one question, propose wording, and wait for the exact string before the draft.

Never repair a line silently; keep a valid line 1 and ask only when missing, done, or failing.

## State

Choose one state from the outcome of Advance, then set it through `workflow-systems.md`:

1. Completed, Discarded, or Someday/Maybe when that question was answered.
2. Line 1 is a bounded wait: Waiting For.
3. Work has started: Work In Progress.
4. Otherwise: Available.

Completed and Discarded close the item; Someday/Maybe leaves it open.
Close only when no line 1, `## Open` empty, every leftover has a destination or removal record, and the user approves.
Reopen only when evidence shows active work or an unmet goal, the user approves, and a line 1 exists.

## Destinations and idle

For each departing action, search all three systems first for a destination: an issue, a task, a `TODO.md` item, a recurrator task, a wiki page, a blog post, or "no hacer".
Ownership decides: a GitHub item defaults to GitHub, a ClickUp item to ClickUp, a Todoist item to Todoist; the sibling team system, or any cross-system creation, needs the user's word.
Link an existing destination; read a file destination and match its structure.
For a wiki page or blog post, create the issue or `TODO.md` item that names it; write no prose.
Four weeks without activity (comment, edit, state, or completion) asks: still committed? Someday/Maybe is exempt; if not, discard or park.

## Changelog and approval

Append one `## YYYY-MM-DD` comment per run, one bullet per event; none when nothing changed.
Use the item's language; include evidence or attestation, destinations for superseded and moved items, reasons for removed items, and links.
Post through the system's comment recipe.
Present one draft with the title, body, comment, state, destinations, and the close, discard, or park. Wait; apply and present again; write only the approved draft as presented.

## Write

Write the title, body, comment, and state through the system's recipes; create or update destinations; close, discard, or park last.
Read back and verify title, body, comment, state, destinations.
Report the item, verdicts, checks, title, state, comment, destinations, files, state changes, verification; nothing was staged or committed.

## Idempotency

Each durable action names its precondition:

- Line 1: computed action differs; after, matches.
- Open or Closed: presence or tag differs; after, matches.
- Context: a material fact differs; after, matches.
- Title: not an outcome; after, it is.
- Comment: event absent; after, present.
- State: the canonical state differs; after, matches.
- Destination: none; after, it exists.
- Close, discard, park, or reopen: Lifecycle conditions hold; after, the state changes.

A run with no new fact and no approved change writes nothing; report "sin cambios".
