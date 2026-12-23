# Git and pull requests

## Commit messages (Conventional Commits)

```text
<type>(<scope>): <imperative summary>

<optional body>

<optional footer>
```

- Types: `feat`, `fix`, `refactor`, `perf`, `docs`, `test`, `chore`, `build`, `ci`, `style`, `revert`. Scope is optional.
- Imperative mood: add, fix, remove. Not added, adds or adding.
- Subject: 50 characters when possible, 72 at most. No trailing period.
- Match the project's capitalization after the colon.
- Skip the body when the subject explains the change. Otherwise the body holds only non-obvious rationale, breaking-change details, migration notes or issue links.
- Wrap the body at 72 characters. Use `-` for bullets.
- Issue references go at the end: `Closes #42`, `Refs #17`.
- Breaking changes use `!` after the type or scope and a `BREAKING CHANGE:` note in the body.
- Always write a body for breaking changes, security fixes, data migrations and reverts.
- No fluff, no emoji, no AI attribution (`Co-authored-by` an assistant, "generated with"), no restating file names the scope already covers.

## Commits

- One commit per layer when a change crosses several: shared contracts, backend, clients (web, admin), docs. Each commit should build on its own when possible.
- Stage files by name. Never `git add -A` blindly in a tree with changes you did not make.
- A pre-commit hook fails: fix the cause, stage again, make a new commit. Never `--no-verify`, never `--amend` after a hook failure.
- Never modify git config.

## Branches

- One branch per task, named `<type>/<short-topic>`: `feat/condominio-roles`, `fix/api-tenant-isolation`, `docs/api-review`.
- Start from the up-to-date main branch (`git fetch`, then fast-forward).
- When the previous PR is not merged yet and the new task builds on it, branch from the previous branch and stack the PR on it (its base is the previous branch; the forge retargets it when the base merges).
- Bring later changes of the base into a stacked branch with `git merge`, never rebase. Never force push a published branch.
- Delete local branches only after checking they are merged (`git branch -d`, not `-D`).

## Pull requests

- The agent opens PRs. The agent never merges them; the user does.
- Push only when the task includes it.
- Body from `/home/vinicius/dotfiles/nix/agents/templates/pull-request.md`: what it depends on, Changes, Tests, Checks with numbers.
- After pushing, follow the CI run of the PR to the end (`gh run watch`). If it fails, read the failed logs, fix the cause, push again, and record what broke in the PR or the related doc.
- When a later commit changes what the PR description says, update the description.
- When a fix belongs to an unmerged PR that introduced the problem, fix it in that PR, so the problem never reaches main.
