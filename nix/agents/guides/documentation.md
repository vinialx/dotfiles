# Documentation

## Layout of a project's docs

```text
docs/
  README.md        # index: every document and every ADR with a one-line summary
  decisions/       # ADRs, NNNN-short-title.md
  standards/       # how code is written and how to extend it
  reviews/         # point-in-time reviews (YYYY-MM-area.md)
  infra/           # environments, services, credentials layout (never the secrets)
  <device-tests>/  # records of tests on real hardware, kept as written
  roadmap.md       # Done, Next, Later, Study items
apps/<app>/ARCHITECTURE.md
AGENTS.md          # points agents to docs/README.md
```

- `docs/README.md` is the entry point. Every new document and ADR is added to it in the same change.
- One canonical source per rule. Other documents link to it instead of copying it.
- Docs change in the same PR as the code they describe.

## ADRs (architecture decision records)

- Template: `/home/vinicius/dotfiles/nix/agents/templates/adr.md`.
- Sections: Status, Context, Decision, Alternatives, Consequences.
- Status line: `accepted (YYYY-MM-DD)`, plus what it replaces and what replaced it. When an ADR replaces part of another, edit the older ADR's status line to link to the new one. Links go both ways.
- A decision taken during the work (with the user or alone) becomes an ADR or an amendment, not just a chat message.
- An accepted decision is not reopened without new evidence; write a new ADR that replaces it.
- Consequences include the costs and the risks accepted, said plainly.

## Standards

- `docs/standards/<subject>.md`: the rules of one subject and the step-by-step to extend it (for example, "adding a route with a permission", "adding a log code").
- When a standard applies to only part of the repo (one language), say so at the top and say how the rest adopts it.
- A tool enforces the standard where possible (lint rule, test over all routes); the doc names the tool.

## ARCHITECTURE.md per app

- Layers and dependency rules, the module dependency graph, the global modules, and a route table (method, path, permission).
- Updated in the same PR that changes modules or routes.

## Roadmap

- `docs/roadmap.md` with Done, Next, Later and Study items.
- Every pending item discovered during work goes there (or into the review that found it) in the same change. Nothing pending lives only in a chat.
- A handoff file for a new session lists only open items and current commands; delete it when they are done.

## Accuracy

- Mark what is planned, partial and operational. Never describe intent as an existing guarantee.
- When code and doc disagree, fix the doc in the same change or record the gap as a finding.
- Records of real hardware tests keep date, firmware, setup and results as observed.

## Learning roadmap (Vault)

The user keeps one learning roadmap per project, in Portuguese, at the root of `/home/vinicius/Vault/0.Roadmaps/`, for example `/home/vinicius/Vault/0.Roadmaps/Access-Control-Platform.md` for intelbras-client-side. A new project gets its own `.md` at that root.

- Organized in "Trilha" sections (one subject each). Find the right track before adding.
- Every new concept, tool or pattern used in the project gets an entry: what it is, why it matters, where it appears in the project ("**No projeto**" with file paths), a resource link, and an exercise when useful.
- Lessons from findings and incidents go in with the finding id (for example "achado R1").
- When a fact recorded there turns out to be false (a review proves the code does something else), correct the entry.
- Edit only the project's own roadmap file.
