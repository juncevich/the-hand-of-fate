# The Hand of Fate

A voting and random selection application with fair rotation support. Users create votes, invite participants by email or define a list of named options, and let a random draw choose a winner. The **Fair Rotation** mode ensures every participant/option wins once per round before anyone wins again.

## System Architecture

```
  Browser (SPA)              Telegram
        │                       │
        │ HTTPS                 │ Telegram API (long-poll)
        ▼                       ▼
  ┌───────────┐         ┌───────────────┐
  │   Nginx   │         │  Bot  (Go)    │
  │  :80/443  │         │  bot/         │
  └─────┬─────┘         └───────┬───────┘
        │ /api/*                │ gRPC :9090
        │                       │
        └──────────┬────────────┘
                   ▼
        ┌──────────────────────┐
        │   Backend  (Kotlin)  │
        │   REST  :8080        │
        │   gRPC  :9090        │
        └──────────┬───────────┘
                   │
                   ▼
        ┌──────────────────────┐     ┌──────────────────────┐
        │     PostgreSQL       │     │   OTel Collector     │
        │       :5432          │     │  → Mimir / Loki      │
        └──────────────────────┘     └──────────────────────┘
```

## Features

- Create votes and invite participants by email
- Define named vote options (tasks, topics, items) as an alternative draw target
- Two draw modes: **Simple** (pure random) and **Fair Rotation** (everyone wins once before the cycle repeats)
- Telegram bot — manage votes without opening the web UI
- Email notifications for invitations and draw results
- Observability: metrics, logs, and traces via OpenTelemetry → Grafana
- Dark/light theme toggle

## Monorepo Structure

```
backend/    Kotlin 2.4.21 + Spring Boot 4.2.0 — REST API + gRPC server
frontend/   React 19 + TypeScript 7 + Vite 8 + Tailwind CSS 4
bot/        Go 1.27.3 — Telegram bot, gRPC client
proto/      Shared protobuf definitions (fate/v1/fate.proto)
infra/
  nginx/      Nginx reverse proxy config
  monitoring/ OTel Collector, Loki, Mimir, Grafana provisioning
  k8s/        Kubernetes manifests: base + local minikube overlay
.github/
  workflows/  backend.yml, frontend.yml, bot.yml, deploy.yml, server-setup.yml
```

## Документация подпроектов

Назначение компонентов и основные сценарии использования:

| Компонент | Документация |
|---|---|
| Backend | [Бизнес-правила, API и уведомления](backend/docs/README.md) |
| Frontend | [Веб-интерфейс и пользовательские сценарии](frontend/docs/README.md) |
| Bot | [Работа с голосованиями через Telegram](bot/docs/README.md) |
| Simulation | [Функциональные сценарии через API и Keycloak](simulation/docs/README.md) |
| E2E | [Браузерные проверки](e2e/docs/README.md) |
| Perf | [Проверка доступности и нагрузочные сценарии](perf/docs/README.md) |
| API | [REST-контракт и генерация моделей](api/docs/README.md) |
| Proto | [gRPC-контракт и генерация кода](proto/docs/README.md) |
| Infra | [Окружения, мониторинг и инфраструктура](infra/docs/README.md) |

## Tech Stack

| Component    | Language / Runtime | Key Libraries                              |
|--------------|--------------------|--------------------------------------------|
| `backend/`   | Kotlin 2.4.21      | Spring Boot 4.2.0, gRPC 1.86.0, Keycloak 26.8.2|
| `frontend/`  | TypeScript 7.0.2   | React 19.3, Vite 8, TanStack Query 5       |
| `bot/`       | Go 1.27.3          | grpc 1.85.0, zap 1.28, viper 1.21            |
| DB           | PostgreSQL         | Flyway migrations (V1–V26)                 |
| Observability| —                  | OpenTelemetry, Mimir, Loki, Grafana        |

## Quick Start

```bash
cp .env.example .env   # set BOT_TOKEN
docker compose up -d
```

Existing PostgreSQL 17/18 volumes need [migration to PostgreSQL 19](infra/POSTGRES_UPGRADE.md)
before starting the updated stack.

| Service   | URL                                   |
|-----------|---------------------------------------|
| Frontend  | http://localhost:3000                 |
| Backend   | http://localhost:8080                 |
| Swagger   | http://localhost:8080/swagger-ui.html |
| Mailpit   | http://localhost:8025                 |
| Grafana   | http://localhost:3001  (admin/admin)  |

**Demo user** (Keycloak dev realm): `admin@admin.com` / `admin123`

## Development

Option 2 — infrastructure in Docker, apps native (hot-reload):

```bash
./dev-start.sh    # starts postgres + mailpit, then backend/frontend/bot natively
./dev-stop.sh     # stop infrastructure
```

Option 3 — full stack in local Kubernetes (minikube, `brew install minikube`):

```bash
./k8s-start.sh            # create/resume cluster, build images, deploy → http://localhost:30080
./k8s-stop.sh             # stop (data kept); --delete removes the cluster
make k8s-dev              # hot reload in the cluster via Tilt (`brew install tilt`), UI → http://localhost:10350
```

Mailpit: http://localhost:30025 · RustFS console: http://localhost:30901/rustfs/console/ · Postgres: `localhost:30432` · Grafana (metrics + pod logs): http://localhost:30300.

### Backend
```bash
cd backend
./gradlew bootRun       # requires postgres on :5432
./gradlew test
./gradlew bootJar
```

### Frontend
```bash
cd frontend
npm install
npm run dev             # dev server on :3000, proxies /api → :8080
npm run dev:mock        # mock API — no backend needed
npm test
npm run build
```

### Proto (gRPC stubs)
```bash
make proto              # regenerate stubs for both bot and backend
make proto-bot          # Go stubs via Buf
make proto-backend      # Java/Kotlin stubs via Gradle
```

### Telegram Bot
```bash
cd bot
go run ./cmd/bot        # requires BOT_TOKEN + GRPC_SERVER_ADDR
go test ./...
```

## Telegram Bot Commands

| Command | Arguments | Description |
|---------|-----------|-------------|
| `/start`, `/help` | — | Welcome message and command list |
| `/link` | `<token>` | Link Telegram to app account (token from Settings page) |
| `/unlink` | — | Unlink account |
| `/votes` | — | List your votes with status and participant count |
| `/vote` | `<id>` | Vote details — title, mode, participants/options |
| `/newvote` | `<title> \| <emails> \| <mode> [\| <options>]` | Create a vote |
| `/draw` | `<id>` | Perform a draw (creator only) |
| `/result` | `<id>` | Last draw result |
| `/history` | `<id>` | Full draw history |

## Deployment

CI/CD via GitHub Actions — three separate pipelines (backend, frontend, bot) feed into a deploy pipeline that gates on all three passing for the same SHA, then deploys artifacts to an Ubuntu VPS via rsync and restarts systemd services.

See [CLAUDE.md](CLAUDE.md) for full architecture details, environment variables, and CI/CD documentation.

## License

MIT
