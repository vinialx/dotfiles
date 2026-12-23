# Design principles

These are expected standards, not claims about any existing code. A gap becomes an explicit task with impact and priority. Do not weaken a rule to fit existing code without recording the risk and the decision.

## Principles

- Secure by default: deny when authorization or validation is not explicit.
- Least privilege for every user, service, device and process.
- Validate at every trust boundary: client, backend, database, broker, device, interface.
- Fail safe: define the behavior when the database, network, broker or device fails.
- Single source of truth for contracts, authorization rules and configuration.
- Verifiable changes: every change carries tests and docs that match its impact.
- No framework, layer or pattern without a maintenance benefit that can be shown.

## Code

- Follow the language's standard layout and naming (camelCase, snake_case, PascalCase, Go idioms).
- Immutable by default (`const`, `readonly`, values not reassigned); pure functions where possible; no global mutable state or hidden side effects.
- Handle errors explicitly where they happen. Never silence an exception or ignore a return code. Prefer typed errors or result types to matching strings.
- One cohesive responsibility per module, explicit dependencies, loose coupling through explicit contracts.
- Separate transport, domain, authorization, persistence and presentation. No business rules in UI components, transport handlers or database details.
- Small functions, specific names, simple control flow. Extract a function or service when it makes a rule, a test or a dependency clearer; no abstraction without a real need.
- No duplicated logic or schemas without one defined source.

## Multi-tenant data

- Every read, update and delete is filtered by the tenant of the request, through one helper (for example `mine(table)`, `one(table, id)`). No default tenant: code that asks for the tenant where there is none throws.
- Composite foreign keys `(tenant_id, id)` so the database refuses links across tenants.
- An id of another tenant answers 404, never 403 (403 confirms the id exists).
- Background jobs pass the tenant explicitly. Cross-tenant code is listed and justified.
- Every resource has a test with two tenants: list, read, change, link.
- Row Level Security is a second barrier, not a replacement for the filter.

## Authorization

- Authorize every operation on the server. The interface is not access control.
- Permissions are a fixed catalog in code, one key per action (`area.resource.action`). Roles are data and list keys.
- Every route declares its permission. A route without one is refused (closed by default), and a test walks every registered route.
- No escalation: a user grants only permissions it has, assigns only roles within them, and manages only users whose role is within them. A locked administrator role computes every permission, so new permissions reach it without migrations.
- Never trust tenant, role or identity sent in the request body.
- Separate permissions for managing users and managing roles.
- Licensed modules are checked on the server too.

## Accounts and one-time credentials

- One account per e-mail on the platform; invitations add access to it. The password always belongs to the person; nobody else chooses it.
- One-time credentials (invitations, activation codes, password reset):
  - random (256 bits), stored only as a hash, shown once;
  - expiry (configurable per credential), revocation, renewal that invalidates the previous one;
  - used in the same `UPDATE ... WHERE unused AND not expired RETURNING` that creates the access, in one transaction, so one use wins;
  - the same answer for any invalid credential (used, expired, revoked, unknown);
  - in links, after `#`, so it stays out of server and proxy logs;
  - attempt limits.
- Answers that must be "the same either way" are tested field by field, not only by status.
- Sessions: revocable, and users can change their own password.

## API

- Validate input with strict schemas at every boundary; normalize explicitly.
- Answer explicit DTOs; never serialize whole database rows.
- Errors help the client without revealing stack traces, SQL, configuration or whether an account exists.
- Parameterized queries only. No input concatenated into SQL, shell commands or paths.
- Review SQL injection, command injection, SSRF, path traversal, XSS, CSRF, unsafe deserialization and mass assignment.
- Validate destination URLs; block internal networks and cloud metadata unless needed. A destination taken from a message (reply-to, callback) is untrusted input.
- Review CORS, CSRF, cookies, security headers and origin checks for the session mechanism used.

## Limits and resources

- Limits per IP, user, tenant, device and sensitive operation: login, activation, credential recovery, anything that creates commands or resources.
- Bound payload size, concurrency, queues, connections, request time and retries. Paginate lists with a hard maximum.
- Timeouts and backoff with jitter on every external call. No unlimited or synchronized retries.
- Limits kept in memory do not hold with several instances; say so where they exist.

## Sensitive data

- Classify data before storing, returning or logging it.
- Never expose passwords, tokens, keys, credential hashes or another tenant's data.
- No secrets in logs, errors, URLs, metrics, traces, public fixtures or UI messages.
- Define retention and deletion for personal and biometric data, attempts, audit, commands and backups. Deleting a person deletes their sensitive data.
- Protect backups and limit operational access.

## Consistency

- The change and "what must be propagated" are written in the same transaction (outbox, or a revision column with a published revision). Fire-and-forget after the commit loses work on a crash.
- Claim rows before processing (`UPDATE ... SET status = 'sending' WHERE status = 'pending' RETURNING`) or use optimistic concurrency (a version column). Never read, plan and then overwrite without checking.
- Messages carry an id; consumers are idempotent. Results of an old command are ignored by command id.
- Use transactions and constraints for invariants across several writes.
- A bad message is dead-lettered after a few attempts, never requeued forever.

## Horizontal scale

- No in-memory state that a second instance would need: throttles, pending replies, job locks, caches without a TTL. Use the database or Redis, per-instance reply queues, advisory locks.
- Bound connection pools; instances × pool must fit the database limit. Attach error handlers to pools.
- Expand/contract migrations; graceful drain on shutdown; readiness checks that test dependencies.
- Capacity is measured with load tests on a realistic dataset and recorded in a `capacity.md` (throughput, p95, CPU, memory, saturation point).

## Configuration

- One validated configuration schema per app, checked at startup; fail with a safe message.
- Production rules in the schema: TLS outside private networks, explicit origins, no insecure defaults.
- No environment values, URLs, ports, limits, topic names or business limits spread in code. Constants that never change live next to the contract that defines them.
- Secrets outside git; `.env.example` without real values and updated with every new variable.

## Observability and audit

- Log codes `AREA_EVENT` in `UPPER_SNAKE`, declared once in a registry with level and fixed English message. Variable values go in fields; context (correlation id, tenant, device) comes from a child logger.
- A redaction list removes tokens, codes, passwords, keys and sensitive payloads. Raw error text that can carry SQL or data is not logged.
- Audit every administrative action, permission change and credential issue or revocation (actor, tenant, target).
- Monitor auth failures, limits hit, provisioning errors, disconnections and commands in an uncertain state. Alerts are useful, logs are not repetitive.

## Dependencies

- Lockfile committed and reviewed with dependency changes.
- Production dependency audit and secret scanning in CI; Dependabot (or equivalent) for packages and CI actions; actions pinned by SHA.
- Evaluate maintenance, permissions and impact before adding a dependency.

## Change checklist

Before finishing a feature or fix, answer:

- Who may run each operation? Is it checked on the server, in the right tenant, with a declared permission?
- What data comes in, is stored, returned or logged? Is there a secret or personal data?
- Which limits, timeouts, retries and rate limits apply?
- What happens under concurrency, replay, timeout, disconnection and partial failure? Can a change be lost between two writes?
- Can it act on the physical world? Does the system tell delivery from real confirmation? (`physical-devices.md`)
- Does it add configuration or a constant? Is there one source and an updated example?
- Does it keep contracts compatible with the supported clients and devices?
- Does it work with two instances of the service?
- Are there tests for success, denied access, tenant isolation, limits and the relevant failures?
- Are migration, rollback, observability and documentation covered where needed?
