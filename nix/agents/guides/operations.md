# Operations

## Files and secrets

- Never edit `.env` or other environment files. Change `.env.example` and tell the user what to set.
- Do not change configuration schemas or environment config without the task asking for it.
- Never print secrets: passwords, tokens, keys, sealed credentials, device passwords. Read them into a variable or a netrc file and refer to the file path.
- Respect `.gitignore`: do not open or list build output, lockfile internals, `node_modules`, binaries, logs.
- Keep runtime artifacts of the work (dumps, scratch files, device notes) in an ignored folder of the project, for example `.runtime/`.

## Tools

- Use the project's build system and scripts (`make`, `bun run`, `go test`, `cargo`...). Auto-detect them.
- A missing command: `nix shell nixpkgs#<pkg> -c <command>`. No global installs, no changes to the system configuration.
- Never run `nixos-rebuild`, `home-manager switch` or similar; tell the user the command.
- Typecheck and lint with quiet flags.

## Reading and searching

- Search before reading: symbol search or `grep`, then read the relevant range, not whole large files.
- Do not infer the content of files you have not read.
- Batch independent tool calls in one step.
- Filter command output (`tail -n 20`, `grep`, `--quiet`) to keep the context small.

## Databases and migrations

- Back up the local database before applying a migration (`pg_dump --format=custom` into the ignored runtime folder).
- Hand-written data steps go inside the generated migration, commented, pointing to the decision.
- Test a data migration on a scratch database restored from the backup, with rows in the old format, before relying on it.
- Never edit a migration that was applied anywhere. Change with a new one (expand/contract).
- Never run migrations against production without an explicit request.

## Git

- No destructive commands unless asked: `reset --hard`, `clean -fd`, force push, `branch -D`, rebase of a published branch.
- Never skip hooks, never change git config, never use interactive flags.
- Details: `git-and-prs.md`.

## Deploys and external systems

- No deploy, release, tag push, image push, infrastructure apply or production migration without explicit approval in the request.
- Before an action that is hard to undo (delete, send, permission change), confirm when the target differs from what was assumed (other branch, host, database, recipient).
- Remove leftovers you created on shared services (queues, vhosts, test databases, cloud objects) and say what you removed.

## Long-running processes

- Run servers and watchers in the background and read their output to confirm they started.
- Prefer single-run test flags over watch mode.
