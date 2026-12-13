# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `say` command: writes text as speech, pads the start, and plays it.
- `voice-on`, `voice-off`, and `voice-replay` OpenCode commands: toggle spoken replies for the session and replay the most recent note.
- `ui-red`, `ui-green`, `ui-refactor`, and `ui-approve` OpenCode commands: run the local UI loop against the make targets.
- `update-issue` OpenCode command: reconcile one GitHub issue around one next action and a dated changelog.
- `workflow-systems.md`: the canonical states, per-system encodings, and read and write recipes used by `update-issue`.
- `atdd-red` OpenCode command: write the acceptance test for the first failing criterion whose test is missing.
- `sync-acceptance` OpenCode command: route each TODO item to its acceptance test, unit test, or UI capture, and empty the backlog.
- `sync-design` OpenCode command: keep `DESIGN.md`'s planned/built status table honest and report prose drift.
- `reconcile-backlog` OpenCode command: reconcile the client's API assumptions and backlog with the live public API, and refresh the spec and test skip reasons.
- `sync-repos` shell function: switch every repository under `~/repositorios` to `develop`, fast-forward it, and push it without hooks.

### Changed

- `update-issue` now reconciles a GitHub issue, a Todoist task, or a ClickUp task, uses GitHub issue statuses instead of labels, and reads the per-system states and recipes from `workflow-systems.md`.
- qed is gone: the OpenCode commands, the documentation contract, and the loop now use the acceptance suite, and `sync-specs` is renamed `sync-acceptance`.
- `ask-me` now carries the merged interview prompt at a middle depth, with tradeoffs, a recommendation, and one stop rule.
- `end` now runs `sync-design` after `sync-agents`, before `sync-docs`, and `sync-acceptance` after `sync-readme`, before `sync-todo`.
- `sync-agents` keeps the developer manual; the system's workflow and shape live in `DESIGN.md`.
- `sync-docs` lists the current public interface only; planned elements live in skipped specs and `DESIGN.md`.
- `sync-acceptance` routes `TODO.md` items to their verification home and leaves design detail to `DESIGN.md`; `TODO.md` is a flat ordered list.
- `task-move` appends to the single `TODO.md` list instead of choosing a section.
- `afk-red` now writes and validates the failing unit test without committing; `afk-fail` owns the Red commit.
- `fail` is now `afk-fail`; it is non-interactive, re-validates the uncommitted failing unit test, and commits it.
- `afk-acceptance` is now `atdd-acceptance`; it reports a failing criterion without a phase error and removes one `skip` for the harness to commit.
- The TDD and AFK commands now distinguish unit tests from acceptance tests; Green and Refactor run only the unit suite.
- `open` starts the session with the development container (`dev-run`).
- The `*-refactor` OpenCode commands now select and accept refactorings by the CRAP mean/max Pareto rule.

### Removed

- The `afk-score` OpenCode command and `quality-practices.md`: their ISO 5055 content moved into `refactor-references.md`.
- The `grill-me` OpenCode command; `ask-me` now covers its exhaustive depth.

### Fixed

- The TDD and AFK commands no longer attempt to exit the shell on failure; the error output already stops the phase.

## [0.1.0] - 2026-11-01

### Added

- `make install` installs or updates the tracked configuration in `$HOME`.
- `devserver` connects to the development server.
- `open <directory>` opens or creates a tmux session for a repository.
- `close <directory>` syncs and closes the tmux session for a repository.
- `fw` opens or creates the free-writing tmux session.
- Paper-phase OpenCode commands: `paper-phase-1-outline`, `paper-phase-2-section`, `paper-phase-3-paragraph`, `paper-phase-4-sentence`, `paper-phase-5-word`, and `paper-phase-6-manuscript`.
- Docs-phase OpenCode commands: `docs-phase-2-section`, `docs-phase-3-paragraph`, and `docs-phase-5-word`.
- Blog OpenCode command: `blog-phase-5-word`.
- TDD and AFK OpenCode commands: `afk-acceptance`, `afk-green`, `afk-red`, `afk-refactor`, `afk-score`, `tdd-green`, `tdd-red`, `tdd-refactor`, and `fail`.
- Reference OpenCode commands: `reference-classify`, `reference-extract`, and `reference-normalize`.
- Task OpenCode commands: `task-add`, `task-focus`, `task-list`, `task-move`, `task-purge`, and `task-remove`.
- Sync OpenCode commands: `sync-agents`, `sync-changelog`, `sync-docs`, `sync-readme`, and `sync-todo`.
- Worktree OpenCode commands: `worktree-open` and `worktree-close`.
- Wiki OpenCode commands: `wiki-add` and `wiki-file`.
- Session and utility OpenCode commands: `ask-me`, `commit-message`, `end`, `fix-citation`, `grill-me`, `iterate-quickfix-list`, `notify-team`, `pr-review`, `release-version`, `stand-by`, `start`, `test-data-mutation`, `tidy-command`, and `write-r-script`.

[Unreleased]: https://github.com/devarops/dotfiles/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/devarops/dotfiles/releases/tag/v0.1.0
