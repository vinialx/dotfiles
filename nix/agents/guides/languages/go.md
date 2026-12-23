# Go

Rules that do not vary between projects. A project's standards (packages, logging, errors) win.

- Format with `gofumpt`; lint with `golangci-lint`. Enforce package dependency rules with `depguard`, and keep the rule and the diagram in the docs together.
- `go test -race ./...` always; integration tests skip cleanly when their service variable is unset, and the CI sets it.
- `govulncheck ./...` in CI; keep Go and dependencies current (a vulnerable toolchain is a high finding).
- Fuzz every parser of untrusted input (`FuzzX(f *testing.F)` with the contract examples as seeds); failing inputs stay in `testdata/fuzz/`.
- Wrap errors with `%w` and context (`probe %s: %w`); lowercase messages without a final period; no sensitive data in error text. Map vendor errors to reasons once, at the adapter boundary.
- Every package has a package comment (what it is for, what it must not depend on), in `doc.go` when it has several files. Exported symbols have GoDoc.
- One responsibility per package, named by what it provides, never `utils`, `common`, `models`. Interfaces are declared where they are consumed.
- `context.Context` first argument on anything that blocks; every goroutine has an owner and an end; `recover` around work that must not stop the process.
- HTTP servers and clients with explicit timeouts and response size limits.
- `go generate` output is committed and checked in CI (`git diff --exit-code`).
