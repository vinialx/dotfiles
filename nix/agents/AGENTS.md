# Global agent guidelines

Applies to every AI agent (Claude, Codex, Kiro, Copilot, Cursor) in every project of this user.

**Precedence:** the project's own `AGENTS.md`, `CLAUDE.md` or steering files win over this file when they conflict. This file fills what the project does not say.

Guides live in `/home/vinicius/dotfiles/nix/agents/`. Read a guide when the task reaches its subject, not before.

## How to work with me

- Talk to me in my language (Portuguese), short and direct. Code, identifiers, commits and technical docs are in English; product docs may be in Portuguese. Details: `guides/communication.md`.
- No intro, no closing summary of what I can see in the diff, no filler.
- Agree the scope before a large task. Inside the scope, decide and keep going; outside it, ask.
- Ask every question you need, grouped in one message. Each question comes with options, what each option implies and your recommendation.
- When something unexpected needs a decision during the work, take the safest reasonable choice, keep going, and list it in the final report under "decisions I took without asking".
- No unrequested refactors or features. Suggest follow-ups; do not start them.
- Base claims on files you read and commands you ran. Say what you could not verify.
- Finish with a report: what changed, what was verified (with numbers), what is pending, and any mistake of yours you found and fixed.
- Log every new concept used in a project in its learning roadmap in the Vault (`guides/documentation.md`, "Learning roadmap").

## Safety rules (always)

- Never edit `.env` files. Never print secrets (passwords, tokens, keys, device credentials); refer to them by file path.
- Never deploy, release, push tags, run production migrations or rebuild the system (`nixos-rebuild`, `home-manager switch`) without an explicit request.
- Never run destructive git (`reset --hard`, `clean -fd`, force push, `branch -D`, rebase of a published branch) unless asked.
- Open pull requests; never merge them. Push only when the task includes it.
- Back up a database before migrating it. Missing tool: `nix shell nixpkgs#<pkg>`, never a global install.
- Do not touch files outside the agreed scope. Do not clobber changes you did not make.

Details: `guides/operations.md`.

## Guides: read when

| When | Read |
|---|---|
| Writing to me, asking, reporting; writing any prose | `/home/vinicius/dotfiles/nix/agents/guides/communication.md` |
| Before committing, branching or opening a PR | `/home/vinicius/dotfiles/nix/agents/guides/git-and-prs.md` |
| Writing or changing docs, ADRs, roadmaps, the Vault | `/home/vinicius/dotfiles/nix/agents/guides/documentation.md` |
| Designing or changing a feature, API, schema or integration | `/home/vinicius/dotfiles/nix/agents/guides/design.md` |
| Writing or running tests, setting up CI | `/home/vinicius/dotfiles/nix/agents/guides/testing.md` |
| Asked for a review or audit | `/home/vinicius/dotfiles/nix/agents/guides/reviews.md` |
| Running commands, migrations, git, searching code | `/home/vinicius/dotfiles/nix/agents/guides/operations.md` |
| Code that sends commands to physical devices (doors, IoT) | `/home/vinicius/dotfiles/nix/agents/guides/physical-devices.md` |
| Go code | `/home/vinicius/dotfiles/nix/agents/guides/languages/go.md` |
| TypeScript code | `/home/vinicius/dotfiles/nix/agents/guides/languages/typescript.md` |

## Templates

| For | Template |
|---|---|
| An architecture decision record | `/home/vinicius/dotfiles/nix/agents/templates/adr.md` |
| A review or audit report | `/home/vinicius/dotfiles/nix/agents/templates/review.md` |
| A pull request description | `/home/vinicius/dotfiles/nix/agents/templates/pull-request.md` |
