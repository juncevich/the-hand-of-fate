---
name: release-checklist
description: Check CI readiness for changed components across backend, frontend, bot, perf, simulation, API contracts, browser tests and infrastructure before pushing or merging.
---

# release-checklist

Use `.github/workflows/*.yml` as the authority for exact commands, versions and path filters. Read the relevant workflows before running checks. This skill checks readiness; it does not authorize publishing or deployment.

## Scope and prerequisites

Inspect `git status --short`, the working-tree diff and the branch diff against the intended base (including staged and untracked files). Run checks for affected components and contract consumers. Documentation-only changes need relevant documentation/harness checks, not the whole application suite.

Use the repository's JDK/Gradle, Node (`frontend/.nvmrc`) and Go (`go.mod`) versions. Install npm dependencies with `npm ci` when needed. Backend integration tests require Docker for Testcontainers (PostgreSQL, RustFS, Keycloak); theme packaging requires JDK and Maven. Report missing prerequisites as skipped/blocked checks rather than claiming success.

## Backend (`backend/`, `proto/`, or `api/openapi.yaml`)

```bash
cd backend
./gradlew generateProto
./gradlew spotlessCheck detekt check bootJar
```

`test` alone runs only unit tests. `check` includes `integrationTest`, OpenAPI snapshot comparison and merged JaCoCo coverage verification (95% lines / 85% branches). Reports: `build/reports/tests/` and `build/reports/jacoco/test/`. `ModularityTest` is included in unit tests; rerun it separately only for focused feedback.

For REST controller/DTO changes, run `make openapi` from root and review the spec and both generated clients together.

## Frontend (`frontend/` or `api/openapi.yaml`)

```bash
cd frontend
npm run check:api
npm run lint
npm test
npm run build-keycloak-theme
```

`npm run build` is useful SPA feedback; the full CI build also packages the Keycloak login/email theme.

## Proto and bot (`proto/` or `bot/`)

From root, run `buf lint` and, for compatibility against the intended PR base, `buf breaking --against '.git#branch=origin/main'` (substitute the actual base if different). Run `make proto` after protobuf changes and update both consumers; use `proto-sync` for mapping guidance.

```bash
cd bot
test -z "$(gofmt -l .)"
go vet ./...
go run honnef.co/go/tools/cmd/staticcheck@latest ./...
go test ./...
go build -o /dev/null ./cmd/bot
```

Do not exclude generated Go files from the formatting gate; CI checks the entire component.

## Simulation (`simulation/`, REST behavior or contract changes)

```bash
cd simulation
go generate ./...
git diff --exit-code -- internal/client/models.gen.go
test -z "$(gofmt -l .)"
go vet ./...
go run honnef.co/go/tools/cmd/staticcheck@latest ./...
go test ./...
go build -o /dev/null ./cmd/simulate
```

These are CI gates. Live scenarios are additional checks and run in the E2E workflow. They need backend, Keycloak through the SPA origin, and Mailpit; use `e2e-scenario` for local/minikube URLs. After intentional regeneration, review and stage generated changes before interpreting a clean-diff check; never discard them just to pass it.

## Perf (`perf/`)

```bash
cd perf
./gradlew spotlessCheck detekt compileGatlingKotlin
```

CI compiles the simulations; `gatlingRun` requires a running target and is a separate load test.

## REST contract (`api/`)

Run the Redocly lint and oasdiff breaking commands with versions pinned in `.github/workflows/api.yml`. Compare against the actual PR base. Intentional breaks need a reason in `api/accepted-breaking-changes.txt` and updates to all consumers; frontend and simulation generated-code checks apply as well.

## Infrastructure and browser E2E

For Kubernetes/nginx/monitoring/compose changes, run `make k8s-check` (Go + Docker, no cluster). Keep shared third-party image tags aligned between compose and Kubernetes.

For full-stack validation, deploy the e2e overlay using `dev-environment`, then run `make k8s-e2e` from root and in `e2e/`:

```bash
npm run typecheck
npx playwright test --shuffle
```

The stack must already be running; the e2e overlay supplies the mock social identity provider and registration rate limits. `make k8s-e2e` does not run Playwright. Use the printed shuffle seed to replay order-dependent failures. Read workflow path filters to determine applicability.

Deployment workflows are manual, and production Keycloak setup is deferred. If changing deployment files, inspect artifact names, secrets/configuration and systemd wiring; do not report the legacy production path ready without resolving its documented Keycloak gap.

## Harness and reporting

For agent instructions or skills, run `make harness-check`. Edit skills directly in `.agents/skills/`.

Report checks run, outcomes and any unmet prerequisites. Distinguish focused feedback from full CI parity; do not rerun successful suites without a new change or unresolved failure.
