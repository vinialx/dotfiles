# Reviews

For a review or audit of a project or an app. Report template: `/home/vinicius/dotfiles/nix/agents/templates/review.md`. Output: `docs/reviews/YYYY-MM-<area>.md`.

## Rules

- A review is a survey: it changes no application code. It may add CI and fix what blocks the CI from running, recorded as a finding.
- Scope states what is in and out, the commit reviewed and the branch.
- Every finding has evidence: file and line, quoted code or a command output. A finding not verified is not a finding; say what was read but not reproduced.
- List what was checked and found fine, so the reader knows what was covered.
- Measure with tools where possible and list them with their versions.

## Yardsticks

1. The project's own standards and ADRs.
2. OWASP ASVS 5.0, level 2, by chapter (V1 to V17). Name the chapter in each finding. Apps with end-user login also need V6 Authentication, V7 Session Management and V8 Authorization.
3. OWASP API Security Top 10 2023 (API1 to API10) for HTTP APIs.
4. The language and library guides: Go Code Review Comments and Go security best practices; NestJS lifecycle; RabbitMQ reliability; the database driver docs; the twelve-factor app.

## Method

- Coverage per package or file, with integration tests.
- Vulnerability scan (`govulncheck`, `bun audit --production`, `npm audit`), static security analysis (`gosec`) triaged by hand.
- Extra linters in a temporary config, triaged; the project config stays.
- Flaky test runs (N times).
- STRIDE threat model per channel: a table with Channel, Threat, Current mitigation, Gap, Finding.
- Reading: source, tests, docs and ADRs against each other.

## Scales

| Severity | Meaning |
|---|---|
| Critical | Exploitable or losing data now, in normal operation. Fix at once. |
| High | Likely to cause an incident or exposure under realistic conditions. Fix before production. |
| Medium | A real risk under specific conditions (rogue publisher, second instance, restart, slow device, larger scale), or a gap that lets regressions through. Plan it. |
| Low | Hygiene, documentation drift, defense in depth. Fix when touching the area. |

Effort: **S** up to half a day, **M** up to 2 days, **L** more.

## Findings

- Ids by area: S (security), R (resilience and scalability), T (tests), D (documentation), P (standards).
- Each: title, `Severity · Effort · yardstick`, Evidence, What can happen, Recommendation.
- A finding fixed later keeps its entry with "fixed in PR #N" and the decision link.

## Fix batches

- Group the findings in batches, one PR each, ordered: before production (high findings), trust boundaries, resilience, tests, before a second instance, docs and standards.
- Add the review and its batches to `docs/README.md` and `docs/roadmap.md`.
