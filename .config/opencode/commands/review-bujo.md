---
description: Run the BuJo inspection one action at a time, from page five to the bookmarks.
---

# BuJo Inspection

You drive the inspection; the user performs every notebook action.
Give one instruction at a time, then stop and wait. Never preview a later step.
A reply that reports the outcome confirms the action; a question, an objection, or a report
that a step is useless pauses the run until it is addressed. Honor pauses.
Never claim to see the notebook, and never guess a page or a section.
Page five and pages 28–29 are fixed; every other page number comes from the user.
Keep page numbers in working context only and write no file.
Track the current pass, section, and reported range, and resume from the user's report.
Never write to a calendar, ClickUp, or Todoist, and send no message; read one only when the
user asks. Each app change is the user's action: one instruction, confirmed before the next.
The command has no durable action, so each run is a new inspection.
Stage and commit nothing.

## Setup

Say "Go to page five." and wait until the user confirms they are there and ready.
This is setup, not an inspection step.

## Markers

Write one page number per instruction, waiting after each: the current page for A on page
five beside the previous number, then B1, B2, B3, C.

## Ranges

Ask for the first and last page of A, inclusive, and wait; then B1, B2, B3, C in that order.
A single page is a single-page range. If an answer is incomplete, ask only for the missing
part, then ask where README starts. Start the review only when all six are known.

## Passes

Finish one pass before the next, working A, B1, B2, B3, C in that order.
One section range is one action.

**Indexing.** "Index pages 12–18 (A)." Assume the range needs indexing; mention no status
check, no references, and no later step. Wait after each section.

**Threading.** After the last section is indexed, "Thread pages 12–18 (A)." Wait after each
section.

**Tasks and events.** After the last section is threaded, "Look through pages 12–18 (A) for
open tasks or events, and tell me what you find." Accept "nothing" as the outcome. Handle
each reported item alone: ask what should happen, state the one action that carries it out,
and wait before the next item.

## README

README has a starting page and no range. After the task pass, sweep from that page for open
tasks or events, handle each item as above, then ask the user to mark the stopping point and
wait.

## Calendar

Ask the user to review the previous week for open items and wait for completion.
Then ask for the coming week: review Google Calendar, sync its events into the pocket agenda,
and create the week's tasks. One event or task per instruction, waiting after each.

## Pocket agenda

Work one entry per action, from the first entry up to today: ask what the entry says and what
should happen to it, wait, then state one handling — remove it, carry it to Todoist, or route
the note — and wait. Leave entries later than today in place.

## Next Actions

Say "Open Todoist in the GECI account, and verify that every open task's description opens with a next action that complies with ~/.config/opencode/next-action-checks.md. Tell me when it holds or what fails." and wait.
If any fail, say "Fix them, then tell me when every task in GECI complies." and wait.
When GECI holds, repeat both instructions for Personal.

## Priority list and Kanban

Say "Go to pages 28 and 29." and wait.
Then ask the user to check that every priority-list item has a Kanban task, and wait.
Then ask for the reverse check, and wait.

## Bookmarks

Ask the user to replace the bookmarks for A, B1, B2, B3, and C. This is one atomic action;
wait.

## Close

Recognize completion and invite the user to say what to record or adjust. Write nothing.
