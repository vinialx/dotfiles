# <Area> review, <Month YYYY>

Review of <what> for security, resilience and scalability, tests, documentation and adherence to the project standards. Survey only: <what was not changed; what came with it, such as CI>. The fixes are proposed in [batches](#proposed-fix-batches), to be chosen.

Reviewed on YYYY-MM-DD, at commit `<sha>` (branch `<branch>`).

## Scope

- Size: files, lines outside tests, test files.
- In scope: paths, docs and ADRs.
- Out of scope: what, and where it depends on this area.

## Yardsticks

1. The project's own rules: standards and ADRs.
2. OWASP ASVS 5.0, level 2: the chapters that apply.
3. OWASP API Security Top 10 2023 (for HTTP APIs).
4. Language, runtime and library guides used.

## Method and tools

| Step | Tool (version) | What it gave |
|---|---|---|
| Coverage | | |
| Vulnerabilities | | |
| Static analysis | | |
| Flaky tests | | |
| Threat model | STRIDE per channel | |
| Reading | Source, tests, docs and ADRs against each other | |

## Severity scale

| Severity | Meaning |
|---|---|
| Critical | Exploitable or losing data now, in normal operation. Fix at once. |
| High | Likely to cause an incident or a security exposure under realistic conditions. Fix before production. |
| Medium | A real risk under specific conditions, or a gap that lets regressions through. Plan it. |
| Low | Hygiene, documentation drift, defense in depth. Fix when touching the area. |

Effort: **S** up to half a day, **M** up to 2 days, **L** more.

## Summary

State of the area in a few sentences, then:

| Area | Critical | High | Medium | Low |
|---|---|---|---|---|
| Security | | | | |
| Resilience and scalability | | | | |
| Tests | | | | |
| Documentation | | | | |
| Standards | | | | |

The high findings, one numbered line each, with links.

## Coverage

Table per package or file (lowest first), totals, skipped tests and why.

## Security

### Threat model (STRIDE per channel)

| Channel | Threat | Current mitigation | Gap | Finding |
|---|---|---|---|---|

### S1. <Title>

**Severity · Effort · yardstick**

- Evidence: file:line, quoted code or command output.
- What can happen:
- Recommendation:

## Resilience and scalability

### R1. ...

## Tests

### T1. ...

## Documentation

### D1. ...

## Standards

### P1. ...

## What matches

What was checked and found fine, by area.

## Proposed fix batches

Each batch is one PR, in the suggested order.

| Batch | Findings | Effort | Why this order |
|---|---|---|---|
| 1. Before production | | | |
