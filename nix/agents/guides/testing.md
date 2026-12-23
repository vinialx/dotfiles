# Testing

## What to test

- Success and failure paths: denied access, tenant isolation (two tenants), validation errors, limits, expiry, revocation, retries.
- Answers that leak nothing: compare fields, not only status codes.
- Concurrency for everything that must happen once: credential use, duplicate creation, idempotent handlers, simultaneous commands.
- Integration with the real database and broker (compose services), not only mocks. A mock that replaces the code under test proves nothing about it.
- Contracts between services, and compatibility with the supported clients and devices.
- A simulator does not prove physical behavior. Validate on real hardware when the property depends on it, and record the test.
- Security does not rest on unit tests alone: add boundary tests and a manual threat review.

## Prove the fix

- A regression test fails on the code before the fix and passes after. Run it both ways (stash the fix, run, restore) and say so in the report.

## Isolation

- Each test file creates its own tenant and data; never rely on shared fixed rows or on data a developer may have.
- Clean up in `finally`/`afterAll`, and sweep leftovers of crashed runs at start-up by a known prefix.
- Unique names with random suffixes, not timestamps modulo something.
- Refuse to run integration tests against a database that is not meant for tests, or require an explicit variable.
- Tests never send commands to real devices or purge shared queues another process uses.

## Migrations

- Run every migration on an empty database (CI starts from one).
- Run data migrations on a scratch copy of a real database with rows in the old format, and check the result with a query.

## Flaky tests

- Run integration suites several times in a row (10 or 20) before calling them stable.
- Wait for a condition with a deadline (`waitFor`, `eventually`), never a fixed sleep. To prove something did not happen, wait for a later positive event.
- Set explicit timeouts for slow suites.

## Coverage

- Coverage is information, not a target. The bar is a test for every unit with logic and every relevant error path.
- Report coverage per file in reviews, with the lowest files listed.

## Running

- During work, run the specific test file or test name first.
- Before finishing: typecheck, lint, format check, unit tests and integration tests of the affected apps.
- Report the numbers: passed, failed, skipped, and why skipped.

## CI

- Separate jobs: static checks (format, lint, types, unit tests, dependency audit) and integration (real services from the compose file, migrations on an empty database, integration tests).
- Show skipped tests and coverage in the job summary.
- New CI starts informative (not required by branch protection) until it is stable.
- Validate workflows with `actionlint`.
