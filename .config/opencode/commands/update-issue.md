---
description: $1: GitHub issue or Todoist task ID/URL. Reconcile one item around one next action and a dated changelog.
---

# Update an Issue or Task

Reconcile one work item: one next action, an open backlog, a closed history, and a dated changelog.
If `$1` is empty, report the missing argument and stop.

## Gate

- A URL's host decides: `github.com` is an issue, `app.todoist.com` a task (ID = last hyphen segment). A bare integer defaults to `IslasGECI/kanban`; any other token is a Todoist ID. A miss stops; no fallback.
- GitHub: `gh issue view` must succeed and the issue must be unlocked; a missing workflow label is a fault; name it and stop.
- Todoist: the tools must exist and `fetch-object` must succeed; otherwise stop.
- Read `~/.config/opencode/next-action-checks.md`; if missing, stop.
- Never stage or commit.

## Read and evidence

Read the record: GitHub with `gh issue view <number> --repo <owner/repo> --comments`; Todoist with `fetch-object`, `find-comments`, `find-activity`, and `view-attachment`.
Fetch relevant URLs; search `$HOME/repositorios`, GitHub, and Todoist.
Read <https://islas.dev/guia_de_estilo/prosa>.
A verdict needs an artifact: a file, commit, merged pull request, item state, comment, attachment, or link.
When the record is silent, ask one question with a recommendation and a reason.
Record an answer absent from the record as `Según <nombre>, <fecha>: <claim>.` in the item's language.
Give each item one verdict: Delivered, Superseded, Moved, Removed, Pending.
Name the replacement or destination for Superseded and Moved; Removed lives only in the comment; Pending goes to line 1 or `## Open`.
Do not mark a negative as delivered; ask. One item, one place.

## Title and next action

The title must state a real outcome, in active voice and short sentences, with English technical terms: what success looks like when finished. Keep a compliant title; otherwise propose the exact rewrite and wait.
Line 1 alone gets the four checks in `~/.config/opencode/next-action-checks.md`. The user names it. Apply the checks in order; report the first failure, ask one question, propose wording, and wait for the exact string before the draft.
Never repair silently; keep a valid line 1 and ask only when missing, done, or failing.

## Body

Write in the item's language: `Context`, `Open`, `Closed` in English; `Contexto`, `Pendientes`, `Terminado` in Spanish.
Line 1 is `- [ ] <next action>. Done: <done>`, or `Hecho:` in Spanish.

```markdown
- [ ] <next action>. Done: <done>

## Context
<what and why, material, references>

## Open
- [ ] <open item, not the next action>

## Closed
- [x] <delivered item>
- [x] <superseded item> (sustituido)
- [x] <moved item> (movido)
```

Start with line 1; omit empty sections; preserve `## Context`; keep list order.
Delivered items are plain; superseded and moved get the language's short tag; removed items live only in the comment.

## Status

Set one workflow label. Todoist's strings are canonical; GitHub uses the same four: `🟠🚧 WIP`, `🔴🪨 bloqueado`, `🟠🔎 reespecificacion`, `⚪⏳ snoozed`.
`Available` is no label; `Completed` and `Abandoned/Obsolete` are state; no review state.
Remove other workflow labels, keep the rest, and on Todoist send the full list.

1. No line 1, no `## Open`: `Completed` if achieved, else `Abandoned/Obsolete`.
2. Goal unclear or contradicted: `Respecification Needed`.
3. Bounded wait: keep `Snoozed` or `Blocked`; if neither, ask time only (`Snoozed`) or otherwise (`Blocked`).
4. Started work: `Work In Progress`.
5. Otherwise: `Available`.

## Lifecycle, destinations, and idle

When line 1 is done, move it to `## Closed`; when replaced, move it to `## Open` if open or `## Closed` if done; ask for the new line 1 from `## Open` or a new one.
Close only when no line 1, `## Open` empty, every leftover has a destination or removal record, and the user approves: GitHub closes as completed or not planned; Todoist completes, recording the abandonment reason.
Reopen only when evidence shows active work or an unmet goal, the user approves, and a line 1 exists: GitHub reopens, Todoist uncompletes.
Never complete a recurring Todoist task; reconcile it and ask the user to act in the app.
Four weeks without activity (comment, edit, label, or completion) asks: still committed? `Snoozed` is exempt; if not, snooze or close.
For each departing item, search both systems for a destination: a GitHub issue, Todoist task, `TODO.md` item, recurrator task, wiki page, blog post, or "no hacer".
Ownership decides: GitHub items go to team destinations, Todoist items to personal ones; cross-system creation needs the user's word.
Link an existing destination; read a file destination and match its structure.
For a wiki page or blog post, create the issue or `TODO.md` item that names it; write no prose.

## Changelog and approval

Append one `## YYYY-MM-DD` comment per run, one bullet per event; none when nothing changed.
Use the item's language; include evidence or attestation, destinations for superseded and moved items, reasons for removed items, and links.
On Todoist, post silent with `notifyUsers: ["none"]`.
Present one draft with the body, title, comment, label, destinations, and the close or reopen. Wait; apply and present again; write only the approved draft as presented.

## Write

Update the title and body with `gh issue edit --title <title> --body-file` or `update-tasks` (content and description only); comment with `gh issue comment --body-file` or `add-comments`; label with `--add-label`/`--remove-label` or the full list; create or update destinations; close or reopen last.
Read back and verify body, title, comment, label, state, destinations.
Report the item, verdicts, checks, title, label, comment, destinations, files, state changes, verification; nothing was staged or committed.

## Idempotency

Each durable action names its precondition:

- Line 1: computed action differs; after, matches.
- Open or Closed: presence or tag differs; after, matches.
- Context: a material fact differs; after, matches.
- Title: not an outcome; after, it is.
- Comment: event absent; after, present.
- Label: the workflow set differs; after, it matches.
- Destination: none; after, it exists.
- Close, complete, or reopen: Lifecycle conditions hold; after, the state changes.

A run with no new fact and no approved change writes nothing; report "sin cambios".
