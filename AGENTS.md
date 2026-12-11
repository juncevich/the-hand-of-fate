# AGENTS.md

Repository instructions for coding agents working on **The Hand of Fate**, a voting application with random draws and fair rotation.

## Start here

- Inspect `git status --short` and the relevant diff; preserve unrelated work.
- Read the affected component's build/configuration and representative implementation before editing. Exact versions come from `backend/build.gradle.kts`, `perf/build.gradle.kts`, `frontend/package.json`, `e2e/package.json`, `bot/go.mod`, `simulation/go.mod`, Gradle wrappers and `frontend/.nvmrc`.
- Use [the project reference](docs/agent-reference.md) for architecture, domain rules, environment variables and deployment details. Read only relevant sections. Component READMEs and `docs/adr/` provide additional context.
- CI commands and triggers live in `.github/workflows/`; `Makefile` exposes generation and environment commands. Prefer these sources over remembered commands.

## Repository map

| Path | Responsibility |
|---|---|
| `backend/` | Kotlin / Spring Boot MVC, JPA / PostgreSQL, REST and gRPC |
| `frontend/` | React / TypeScript / Vite, SPA and Keycloak login/email theme |
| `bot/` | Go Telegram bot, backend gRPC client |
| `simulation/` | Go functional scenarios through real Keycloak and Mailpit |
| `e2e/` | Playwright browser tests against an already running stack |
| `perf/` | Gatling simulations; CI compiles, live load runs are separate |
| `proto/`, `api/` | Protobuf sources and committed generated REST contract |
| `infra/` | Compose support, nginx, Keycloak, local Kubernetes and monitoring |

## Implementation constraints

- Backend business modules expose their base package as API; subpackages are private. `shared` depends on nothing; business modules must not depend on `platform`. Follow `ModularityTest` and existing module layout.
- Domain objects are plain Kotlin, persistence entities live separately. Business rules belong to aggregates; services coordinate transactions, ports and side effects.
- Keycloak owns registration, passwords, sessions and social login. Backend validates access tokens and provisions profiles; frontend uses `src/auth/session.ts`. Do not reintroduce application-owned login or refresh tokens.
- REST controllers are the source of truth. After changing a REST controller/DTO, run `make openapi` and include `api/openapi.yaml`, frontend schema and simulation models. Frontend REST types alias generated schemas.
- After protobuf changes, run `make proto`, update both consumers and check compatibility with Buf. Generated files are regenerated rather than hand-edited.
- Add Flyway migrations; never rewrite applied ones. Determine the next version from the directory. Demo identities belong to Keycloak's dev realm; keep the historical `seedDemoUser` placeholder false.
- Frontend pages use custom hooks for server state; React Query handles server state, Zustand handles session/theme. Mark intentionally unawaited promises with `void`.
- Use existing MockK and standalone MockMvc conventions for unit tests. Integration tests live in `backend/src/integrationTest/` and use Testcontainers.

## GitHub workflow

1. Reuse or open a repository Issue before implementation. Record the goal, scope, and verifiable acceptance criteria. Use the Issue as the card on the existing GitHub Project when available. Move it through Backlog, In Progress, In Review, and Done as work progresses.
2. Start a dedicated branch from current `origin/main`, for example `feature/123-vote-history` or `chore/123-update-harness`. Use a separate checkout when the current working tree contains unrelated changes.
3. Review your own diff against the Issue and run the applicable checks from `release-checklist`. Open a PR against `main` and link it with `Closes #123` when it completes the Issue. Use draft status while work is in progress. Record the checks actually run and any failures or gaps.
4. Once the PR is ready for review, delegate a read-only review to a separate [reviewer agent](.agents/reviewer.md). Give it the Issue, base and current PR head commit, full diff, and check results. Publish the reviewer’s findings and verdict on the PR with the reviewed commit. After fixes, request a new review of the updated head.
5. Track CI and review threads until applicable checks pass, the latest head has a passing independent review, and blocking feedback is addressed. Report the PR link and readiness. Leave the merge to the repository owner unless they explicitly authorize it. Confirm the Issue and Project status after the merge when following up.

### Replies to PR comments

- Publish agent reviews and comments through the [manual GitHub Actions workflow](docs/agent-reference.md#publishing-pr-messages-as-a-bot). If the workflow is unavailable, keep the draft in chat for the owner. Never publish agent-authored messages through the owner’s account.
- During an active PR task, check new GitHub review threads when checking CI and before reporting readiness. After handoff, the owner can send the PR or comment link in chat and ask for a reply.
- Read the thread and the referenced diff before replying. Answer in the same GitHub thread. For a requested change, reply with the fix and commit or explain the current behavior and why the change is unnecessary. For a question, explain the relevant behavior and point to the code or test that supports it.
- Check the thread for an existing reply before posting again. Leave resolution to the reviewer unless the owner asks you to resolve it. Track blocking feedback until it is addressed.

## Choose the relevant skill

Skills live in `.agents/skills/<name>/SKILL.md`.

| Task | Skill |
|---|---|
| Start, stop or diagnose Docker/minikube/Tilt | `dev-environment` |
| Add backend endpoint/service/persistence | `backend-module-scaffold` |
| Add Flyway migration | `new-migration` |
| Change protobuf | `proto-sync` |
| Run Go functional scenarios | `e2e-scenario` |
| Audit code quality | `quality-check` |
| Check readiness / CI parity | `release-checklist` |
| Upgrade dependencies | `update-dependencies` |

## Validation

Run checks relevant to the change; report what passed, failed or could not run. Full CI parity is described in the `release-checklist` skill.

| Scope | Commands (inside component unless stated) |
|---|---|
| Backend unit feedback | `./gradlew test` |
| Backend full gate | `./gradlew spotlessCheck detekt check bootJar` (Docker for integration tests; coverage included) |
| Frontend | `npm run check:api`, `npm run lint`, `npm test`, `npm run build-keycloak-theme` (JDK + Maven) |
| Bot / simulation | `go vet ./...`, `go run honnef.co/go/tools/cmd/staticcheck@latest ./...`, `go test ./...`, build the command; check gofmt |
| Perf | `./gradlew spotlessCheck detekt compileGatlingKotlin` |
| Browser | `npm run typecheck`, `npx playwright test --shuffle` (running e2e stack) |
| Infra | `make k8s-check` from root (Go + Docker) |
| Agent instructions / skills | `make harness-check` from root (Python 3, no services) |

For UI work without backend, use `cd frontend && npm run dev:mock`. Full local setup is documented in `dev-environment`; use the existing stack when possible. Kubernetes commands target context `hand-of-fate`. Deploy workflows are manual and the production Keycloak setup remains deferred; readiness checks do not imply a deploy.

## Maintaining this harness

Edit `AGENTS.md` for repository instructions and `docs/agent-reference.md` for detailed context. Edit skills in `.agents/skills/`, then run `make harness-check`. Keep commands aligned with build scripts and CI; avoid duplicating version tables in this entrypoint.
