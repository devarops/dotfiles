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

Say "Go to page five and update the page range for A, B1, B2, B3, and C." and wait until the user
confirms they have done so.
This is setup, not an inspection step.

## Ranges

Ask for the page ranges of A, B1, B2, B3, C, and the starting page of the README section.
A single page is a single-page range. If an answer is incomplete, ask only for the missing part.
Start the review only when all six are known.

## Passes

Finish one pass before the next, working A, B1, B2, B3, C in that order.
One section range is one action.

**Indexing.** "Index pages <range of section A>."
Wait after each section before moving to the next.
Repeat for B1, B2, B3, and C.

**Threading.** After section C is indexed, "Thread pages <range of section A>."
Wait after each section before moving to the next.
Repeat for B1, B2, B3, and C.

**Tasks and events.** After section C is threaded, "Look through pages <range of section A> for
open tasks or events."
Wait after each section before moving to the next.
Repeat for B1, B2, B3, and C.

## README

The README section has a starting page and no range. After section C is handled, say
"Look through the READMEs, starting at page <starting page of the README section>, for open tasks or
events, and add a mark at the end of each README."

## Pocket agenda

After the README section is handled, say
"Empty the pocket agenda, up to today's date, migrating any notes to index cards, open tasks to
Todoist, and events to the calendar."

## Calendar

Ask the user to review the previous week for open items and wait for completion.
Then ask for the coming week: review Google Calendar, sync its events into the pocket agenda,
and create the required tasks.

## Next Actions

Say "Open Todoist in the GECI account, and verify that every open task's description opens with a next action that complies with ~/.config/opencode/next-action-checks.md." and wait.
If any fail, say "Fix them, then tell me when every task in GECI complies." and wait.
When GECI holds, repeat both instructions for Personal.

## Priority list and Kanban

Say "Go to pages 28 and 29." and wait.
Then ask the user to check that every priority-list item has a Kanban task, and wait.
Then ask for the reverse check, and wait.

## Bookmarks

Ask the user to replace the notebook's bookmarks.
