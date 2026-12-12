# AGENTS.md

Typed Go client for the VibeXP REST API (`github.com/vibexp/api-client-go`), generated with `oapi-codegen` from the OpenAPI specification in [`vibexp/vibexp`](https://github.com/vibexp/vibexp) (`backend/openapi.yaml`).

## Layout

- `types.gen.go`, `client.gen.go` — Generated schema models and HTTP client. **Do not edit by hand**; changes are overwritten on the next release.
- `doc.go` — Package documentation.
- `oapi-codegen-types.yaml`, `oapi-codegen-client.yaml` — `oapi-codegen` configuration files.
- `scripts/generate.sh` — Bundles the multi-file OpenAPI spec with `@redocly/cli`, runs `oapi-codegen`, and runs `go mod tidy`.
- `Makefile` — Developer targets (`generate`, `build`, `vet`, `check`, `tidy`, `hooks-install`).
- `.github/workflows/ci.yml` — Checks out `vibexp/vibexp`, runs `make generate`, `go build ./...`, and `go vet ./...`.
- `.github/workflows/release.yml` — Spec-driven release workflow (`workflow_dispatch`) that regenerates, gates with `go build`/`go vet`, commits, and tags `v0.x.0`.

## Setup, Build & Checks

Requires Go 1.26+ and Node.js 22+ (for `npx @redocly/cli` during generation).

```bash
# Build and vet committed Go code
make build
make vet

# Regenerate from a local backend checkout (or clone vibexp/vibexp into spec-src/)
VIBEXP_SPEC=/path/to/vibexp/backend/openapi.yaml make generate

# Full CI gate (generate + build + vet)
VIBEXP_SPEC=/path/to/vibexp/backend/openapi.yaml make check
```

## Git Hooks

Install pre-commit and pre-push hooks once after cloning:

```bash
make hooks-install   # runs: pre-commit install --install-hooks
```

- **Commit stage (`pre-commit`)**: merge/case conflict checks, large-file guard, private-key detection, YAML check, `actionlint`, `.env` file block, `gofmt` check, and direct-commit guard on `main`.
- **Push stage (`pre-push`)**: `go build ./... && go vet ./...` and (when `VIBEXP_SPEC` or `spec-src/backend/openapi.yaml` is present) `make generate && git diff --exit-code`.

Keep `.pre-commit-config.yaml` in sync with `.github/workflows/ci.yml`.

## Conventions & Gotchas

- **Never hand-edit `*.gen.go`**: API changes belong in `vibexp/vibexp`'s OpenAPI spec; this repo regenerates from it.
- **Stay on `v0.x`**: releases intentionally remain on `v0.x` to avoid Go's `/v2+` module path suffix requirement.
- **Pin GitHub Actions by full commit SHA** in `.github/workflows/*.yml`.
