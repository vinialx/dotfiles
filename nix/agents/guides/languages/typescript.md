# TypeScript

Rules that do not vary between projects. A project's standards win.

- `strict`, plus `noImplicitOverride`, `noFallthroughCasesInSwitch` and `noUncheckedIndexedAccess`. Every source folder (scripts included) is in `include` and in the format globs.
- Layer rules enforced by lint, not by habit: `no-restricted-imports` (for example, the database library only in repositories; no repository imported by a service of another module).
- `@typescript-eslint/no-floating-promises` and `no-misused-promises`. A fire-and-forget call is `void` plus a `catch` that logs.
- Validate at every boundary with zod (bodies, params, queries, env, messages from brokers). Shared contracts live in one package used by backend and clients; never redefine a schema in a client.
- Types come from the schema or the database (`z.infer`, `$inferSelect`); no hand-written copies.
- Prettier for formatting, checked in CI (`format:check`).
- Dependency audit of production packages in CI (`bun audit --production`, `npm audit --omit=dev`).
- Prefer `const`, pure functions, `readonly`; no global mutable state.
- Typed errors (`class XError extends Error`) instead of string matching.
- Exported symbols get TSDoc when the project adopts it; at least the services, repositories and contracts.
