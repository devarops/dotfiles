# Workflow systems

One work item has exactly one state. This file owns every system-specific string, call, and
quirk; a command names only the state.

## States

- **Available**: no action has started.
- **Work In Progress**: the next action is underway.
- **Waiting For**: the next action waits on someone else, a review, an answer, or a dependency.
- **Completed**: the goal is achieved; the item closes.
- **Someday/Maybe**: parked and still open; no commitment now.
- **Discarded**: not achieved and never will be; the item closes.

## Encoding

| State | GitHub status | Todoist label | ClickUp status |
|---|---|---|---|
| Available | Todo | none | `inactivo` (write); `revisada` reads as Available |
| Work In Progress | In progress | `🟠🚧 WIP` | `activo` |
| Waiting For | In review | `🔴🪨 bloqueado` | `bloqueada \| avisos` |
| Completed | Done | task completed | `terminado \| cancelado` |
| Someday/Maybe | Backlog | `⚪⏳ snoozed` | `pendientes` |
| Discarded | Not planned | task completed | archived |

- GitHub encodes the state as its issue status. A null status reads as Backlog; the `Status:`
  labels are ignored.
- Todoist encodes the state as at most one workflow label; Available has none. Completed and
  Discarded both complete the task, and the comment says which.
- ClickUp encodes the state as the task status, except Discarded, which archives the task.

## GitHub

- **Gate**: `gh api repos/<owner>/<repo>/planning-statuses` must succeed; a 404 stops the run.
  The issue must be unlocked.
- **Read**: `gh issue view <n> --repo <owner>/<repo> --comments`; the status with
  `gh api repos/<owner>/<repo>/issues/<n> --jq '.status'`.
- **Write**: title and body with `gh issue edit --title <title> --body-file <file>`; comment
  with `gh issue comment --body-file <file>`; state with
  `gh api --method PATCH repos/<owner>/<repo>/issues/<n> -f status='<status>'`.
- **Create**: `gh api --method POST repos/<owner>/<repo>/issues -f title='<title>'
  -F body=@<file> -f status='<status>'`.
- New issues default to Backlog; set Todo for Available. An open status reopens a closed
  issue; Done and Not planned close it. Duplicate needs the issue it duplicates.
- Automation: assigning a person moves Backlog to Todo; a draft pull request moves to In
  progress; a ready or open pull request moves to In review; In review returns to In progress
  when the last ready pull request leaves review. Reconcile to the canonical state.
- Comments notify watchers; GitHub has no silent comment.

## Todoist

- **Gate**: the Todoist tools exist and `fetch-object` resolves the task. The task ID is the
  last hyphen-separated segment of the task URL.
- **Read**: `fetch-object` with `type: "task"` and the ID, `find-comments`, `find-activity`,
  and `view-attachment`.
- **Write**: `update-tasks` with content, description, and the complete label list; it
  replaces all labels, so send the workflow label plus every context label and drop any other
  workflow label. Never send priority, due date, section, or project. Comment with
  `add-comments` and `notifyUsers: ["none"]`. Complete with `complete-tasks`; reopen with
  `uncomplete-tasks`.
- **Create**: `add-tasks` with content and description; no workflow label for Available.
- Never complete a recurring task; reconcile it and ask the user to act in the app.

## ClickUp

- **Scope**: only tasks in `Ciencia de Datos / Kanban` (list `901707117019`). Any other list
  stops the run.
- **Gate**: the ClickUp tools exist, `clickup_get_task` resolves the task, and the task's list
  is Kanban. The task ID is the last path segment of an `app.clickup.com/t/<id>` URL.
  `clickup_get_user` gives the account time and timezone.
- **Read**: `clickup_get_task` with description, attachments, and subtasks;
  `clickup_get_task_comments`; `date_updated` is the activity signal.
- **Write**: `clickup_update_task` with `name`, `markdown_description`, and `status`. Comment
  with `clickup_create_comment`; delivery is silent unless `notify_all` is true. Discard with
  the `task: archive` operator, after `clickup_get_operators` for its parameters, and use
  `task: unarchive` before reopening or parking an archived task.
- **Create**: `clickup_create_task` in the Kanban list, with `inactivo` for Available.
- Write `inactivo` for Available and read `revisada` as Available. `pendientes` is the list
  default and means Someday/Maybe. Never use tags for workflow state.

## Lifecycle

- **Complete**: GitHub Done; Todoist `complete-tasks`; ClickUp `terminado | cancelado`.
- **Discard**: GitHub Not planned; Todoist `complete-tasks`; ClickUp `task: archive`.
- **Park**: GitHub Backlog, which reopens a closed issue; Todoist `uncomplete-tasks` if
  needed, then the snoozed label; ClickUp `task: unarchive` if needed, then `pendientes`.
- **Reopen**: set an open state; Todoist `uncomplete-tasks`; ClickUp `task: unarchive`.
