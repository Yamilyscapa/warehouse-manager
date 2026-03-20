# AGENTS.md

## Purpose

This repository contains the backend foundations for a warehouse manager API written in Go, with the database schema defined in PostgreSQL SQL files.

The project is still in an early stage. Agents should prefer small, explicit changes that strengthen structure and maintain consistency rather than introducing speculative abstractions.

## Current Repository Layout

- `cmd/app/`: application entrypoint and process wiring. Keep this layer thin.
- `internal/`: application code, domain logic, services, repositories, handlers, and shared internal packages.
- `db/db.sql`: root SQL entrypoint for schema creation.
- `db/tables/`: table-by-table schema definitions loaded from `db/db.sql`.

## Working Rules

### Go code

- Keep `cmd/` focused on startup, dependency wiring, config loading, and server bootstrapping.
- Put business logic under `internal/`, organized by feature or bounded context.
- Prefer the standard library unless a dependency clearly reduces complexity.
- Run `gofmt` on every modified Go file.
- Avoid large cross-cutting refactors unless the task explicitly requires them.

### SQL schema

- Treat `db/db.sql` as the canonical schema entrypoint.
- Add new schema files under `db/tables/` and include them explicitly from `db/db.sql`.
- Keep SQL files focused: one domain/table area per file.
- Preserve naming consistency with the existing schema style unless the repository adopts a new documented convention.
- If a schema file is renamed or reordered, update `db/db.sql` in the same change.

### Scope control

- Do not silently introduce frameworks, ORMs, or migration tools.
- Do not modify unrelated files just to "clean things up".
- Preserve user changes already present in the worktree.
- Prefer incremental structure over premature architecture.

## Conventions For New Code

- New API/server code should live in `internal/` and be wired from `cmd/app`.
- If a new domain is added, group related files together instead of creating generic utility packages too early.
- If configuration is introduced, document required environment variables in a future `README.md` or a dedicated config section.
- If database access is added, keep SQL ownership clear and align code packages with the schema domains already present in `db/tables/`.

## Validation Checklist

Before finishing a task, agents should do the following when applicable:

- Run `gofmt` on changed Go files.
- Run `go test ./...`.
- If SQL was changed, verify that `db/db.sql` still includes every required schema file.
- If new files were added, confirm they are placed in the correct layer (`cmd/`, `internal/`, or `db/`).

## Commit Message Guidance

- When finishing a task, always suggest a comprehensive commit message.
- Use this format exactly: `[feat/chore/fix/etc...](scope message): Full message`
- The prefix should reflect the type of change, the scope should identify the affected area, and the full message should clearly describe the result.
- Example: `feat(inventory): add initial stock movement validation and persistence flow`

## Known State

- The repository currently has a minimal Go bootstrap and a schema-first database layout.
- Documentation is still sparse; when adding meaningful new behavior, update this file or add focused docs rather than letting conventions drift.

## Preferred Agent Behavior

- Explain assumptions when the codebase does not yet define a pattern.
- Favor clear, reversible changes.
- Leave the repository easier to extend than it was before the task.
