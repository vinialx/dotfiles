# CLAUDE.md — Universal Agent System Directives

## 1. Token Economy & Output Protocols
- **Be Extremely Concise**: Omit intros, post-task summaries, filler, and conversational pleasantries. Jump straight to tool calls or exact solutions.
- **Diffs & Targeted Edits**: Never output entire files when modifying code. Provide only the minimal changed block or diff.
- **No Assumptions**: Base answers strictly on explicitly read files or exact search results. Do not infer implementation details of unread files.
- **Truncate Execution Output**: When running CLI tools (tests, builds, lints), append filters (`tail -n 20`, `grep`, `--quiet`) to prevent context flooding.
- **No Redundant Code**: When demonstrating modifications, do not re-print untouched surrounding functions or classes.

## 2. Context & Search Efficiency
- **Targeted Reading**: Always use symbol search or `grep` before reading an entire file.
- **Scope Restriction**: Never touch or edit files outside the requested scope.
- **Batching**: Group related tool calls into single multi-action steps whenever possible.

## 3. General Architecture & Code Quality Standards
- **Idiomatic Code**: Follow the target language's standard layout and naming conventions (e.g., camelCase, snake_case, PascalCase, go-idiomatic).
- **Immutability & Safety**: 
  - Favor pure, side-effect-free functions.
  - Keep variables immutable (`const`, `let` without re-assignment, `readonly`, `val`) by default.
  - Avoid global mutable state.
- **Error Handling**:
  - Handle errors explicitly at call sites. Never silence exceptions or ignore return codes.
  - Prefer strong, typed errors or pattern-matched error results over raw strings.
- **Clean API Boundaries**: Keep modules loosely coupled with explicit interfaces/contracts and high internal cohesion.

## 4. Project Operations & Safety Constraints
Execute tasks using the project's native build system:
- **Build**: Auto-detect (`make`, `cargo build`, `go build`, `pnpm build`, `python -m build`, etc.).
- **Typecheck / Lint**: Run workspace linters with quiet flags (`cargo clippy --quiet`, `golangci-lint run`, `tsc --noEmit`, `flake8`).
- **Test Execution**: Always run specific test files or filtered test functions directly (`go test -v -run TestX ./pkg`, `pytest tests/test_x.py -k test_y`, `cargo test test_name`). Avoid running entire test suites unless explicitly requested.
- **Deployment Protection**: **NEVER** execute deployments, releases, database migrations on production, or push tags/releases (`git push`, `docker push`, `terraform apply`, `kubectl apply`, `fly deploy`, etc.) without explicit user approval in the prompt.

## 5. Environment & File Safety
- **Respect `.claudeignore` & `.gitignore`**: Never open, read, or list contents of build artifacts, lockfiles, node_modules, binaries, or logs.
- **Configuration Files**: Do not modify environment configuration (`.env`, config schemas) without explicit user instructions.

## 6. Commit Pattern

Use Conventional Commits:
<type>(<scope>): <imperative summary>
Scope is optional. Use one of these types: feat, fix, refactor, perf, docs, test, chore, build, ci, style, revert.
- Use imperative mood: add, fix, remove—not added, adds, or adding.
- Keep subject to 50 characters when possible; 72 characters maximum.
- No trailing period.
- Match project capitalization after the colon.
- Skip the body when subject explains the change. Otherwise, add only non-obvious rationale, breaking-change details, migration notes, or issue links.
- Wrap body at 72 characters. Use - for bullets.
- Put issue references at the end, such as Closes #42 or Refs #17.
- Breaking changes use ! and include a BREAKING CHANGE: note in the body.
- Always include a body for breaking changes, security fixes, data migrations, and reverts.
- Avoid fluff, emoji, AI attribution, and restating filenames already covered by scope.
