# Dependency Updates

## 2026-11-28

Stable dependency refresh; per user request, majors included. Versions checked against the upstream registry on 2026-11-27/28.

### google.golang.org/genproto/googleapis/rpc `v0.0.0-20261104224025-d1e00e9f33ab → v0.0.0-20261123191846-1e707ab9fbc2`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/google.golang.org/genproto/googleapis/rpc?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### github.com/grpc-ecosystem/grpc-gateway/v2 `v2.33.0 → v2.34.0`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/github.com/grpc-ecosystem/grpc-gateway/v2?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### go.opentelemetry.io/auto/sdk `v1.2.1 → v1.2.2`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/go.opentelemetry.io/auto/sdk?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### golang.org/x/net `v0.62.0 → v0.63.0`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/golang.org/x/net?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### golang.org/x/sys `v0.49.0 → v0.50.0`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/golang.org/x/sys?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### golang.org/x/text `v0.43.0 → v0.44.0`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/golang.org/x/text?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

### google.golang.org/genproto/googleapis/api `v0.0.0-20261104224025-d1e00e9f33ab → v0.0.0-20261123191846-1e707ab9fbc2`

- Resolved via the Go module proxy; `go mod tidy` refreshed the graph. Module release history: https://pkg.go.dev/google.golang.org/genproto/googleapis/api?tab=versions. Intermediate behavioral release notes have not been fully reviewed.

Validation: `go test ./...`, `go build ./...` and `go vet ./...` was run separately; see verification below. Other explicitly retained modules are unchanged; generated code is regenerated rather than hand-edited.

Verification update: `go vet ./...` and `go run honnef.co/go/tools/cmd/staticcheck@latest ./...` both passed.

## 2026-11-06 — stage 4: Go dependency updates

Checked `go list -m -u -json all` against the Go proxy and upstream release endpoints. Per user request, majors included; no new stable major of the direct application dependencies was identified. Scope: explicitly required modules and their necessary dependency changes, not forced upgrades of modules used only by upstream packages/tests.

### github.com/spf13/pflag `v1.0.10 → v1.1.0`

- [v1.1.0 release notes](https://github.com/spf13/pflag/releases/tag/v1.1.0): adds unknown-flag argument handling and fixes typed flag errors, string-map pointer stability, nil defaults, IP/slice validation and output destinations. The upstream notes identify v1.0.10 as the preceding release, so there are no intermediate releases to cover.
- Remains an indirect dependency of Viper; no configuration or application API changes were needed.

### google.golang.org/genproto/googleapis/rpc `v0.0.0-20261026165753-2ffab32bce7e → v0.0.0-20261104224025-d1e00e9f33ab`

- Updated to the current Go proxy revision together with the api submodule. [Full upstream comparison](https://github.com/googleapis/go-genproto/compare/2ffab32bce7e...d1e00e9f33ab) contains one automatic regeneration commit (#1367); no intermediate commits are omitted.
- ErrorInfo consumers compile and bot tests pass; the application-owned proto contract and generated bot stubs remain unchanged.

### google.golang.org/genproto/googleapis/api `v0.0.0-20261026165753-2ffab32bce7e → v0.0.0-20261104224025-d1e00e9f33ab`

- Aligned with rpc at the same regeneration revision. [Upstream changes](https://github.com/googleapis/go-genproto/compare/2ffab32bce7e...d1e00e9f33ab), [module metadata](https://proxy.golang.org/google.golang.org/genproto/googleapis/api/@latest).

### Validation and unchanged dependencies

- Passed on Go 1.27.3: `go mod tidy`, `go mod verify`, `go build ./...`, `go test -json ./...` (170 tests passed across 4 tested packages, no failures), and `go vet ./...`.
- go.sum refreshed and obsolete checksums for the replaced versions removed by tidy. No application or test source changes were required.
- Other explicit requirements are already at their current releases: Telegram API v5.5.1, Viper v1.21.0, zap v1.28.0, gRPC v1.85.0, protobuf v1.36.12, OpenTelemetry core v1.47.0 and the matching contrib/log exporters, plus the remaining declared indirect modules. Kept the Go directive at 1.27.3.
- `go list -m -u all` also reports updates to modules present in upstream module graphs but absent from this project's explicit requirements; those were not added as artificial requirements. No prerelease was introduced. Current-version documentation tables do not quote the replaced pflag or genproto revision, so no table edits were needed. Live Telegram/backend flows were not run.

## 2026-11-02 — all dependencies, majors in scope

Latest stable releases checked against the upstream registries on 2026-11-02; per user request, majors included. No minimum release-age restriction in this pass. Pre-releases are excluded. YAML compatibility constraints, where applicable, are listed below; source and module-history links provide the upstream change references.

### Go directive `1.27.1 → 1.27.3`

- Current stable patch of the Go 1.27 line, aligned in both modules; [Go release history](https://go.dev/doc/devel/release#go1.27.3). Build images follow `golang:1.27-alpine`.

### google.golang.org/genproto/googleapis/rpc `v0.0.0-20260928230214-8a89bd6388cc → v0.0.0-20261026165753-2ffab32bce7e`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v0.0.0-20261026165753-2ffab32bce7e](https://pkg.go.dev/google.golang.org/genproto/googleapis/rpc@v0.0.0-20261026165753-2ffab32bce7e); [module versions](https://proxy.golang.org/google.golang.org/genproto/googleapis/rpc/@v/list).

### google.golang.org/grpc `v1.84.0 → v1.85.0`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v1.85.0](https://pkg.go.dev/google.golang.org/grpc@v1.85.0); [module versions](https://proxy.golang.org/google.golang.org/grpc/@v/list).

### github.com/grpc-ecosystem/grpc-gateway/v2 `v2.30.0 → v2.33.0`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v2.33.0](https://pkg.go.dev/github.com/grpc-ecosystem/grpc-gateway/v2@v2.33.0); [module versions](https://proxy.golang.org/github.com/grpc-ecosystem/grpc-gateway/v2/@v/list).

### go.opentelemetry.io/proto/otlp `v1.11.0 → v1.11.1`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v1.11.1](https://pkg.go.dev/go.opentelemetry.io/proto/otlp@v1.11.1); [module versions](https://proxy.golang.org/go.opentelemetry.io/proto/otlp/@v/list).

### go.yaml.in/yaml/v3 `v3.0.5 → v3.0.6`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v3.0.6](https://pkg.go.dev/go.yaml.in/yaml/v3@v3.0.6); [module versions](https://proxy.golang.org/go.yaml.in/yaml/v3/@v/list).

### golang.org/x/net `v0.59.0 → v0.62.0`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v0.62.0](https://pkg.go.dev/golang.org/x/net@v0.62.0); [module versions](https://proxy.golang.org/golang.org/x/net/@v/list).

### golang.org/x/sys `v0.48.0 → v0.49.0`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v0.49.0](https://pkg.go.dev/golang.org/x/sys@v0.49.0); [module versions](https://proxy.golang.org/golang.org/x/sys/@v/list).

### golang.org/x/text `v0.42.0 → v0.43.0`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v0.43.0](https://pkg.go.dev/golang.org/x/text@v0.43.0); [module versions](https://proxy.golang.org/golang.org/x/text/@v/list).

### google.golang.org/genproto/googleapis/api `v0.0.0-20260928230214-8a89bd6388cc → v0.0.0-20261026165753-2ffab32bce7e`

- Updated declared module version; build, unit tests and go vet pass.
- Upstream source/change history: [v0.0.0-20261026165753-2ffab32bce7e](https://pkg.go.dev/google.golang.org/genproto/googleapis/api@v0.0.0-20261026165753-2ffab32bce7e); [module versions](https://proxy.golang.org/google.golang.org/genproto/googleapis/api/@v/list).

### Checked, left unchanged

- Telegram API `v5.5.1`, Viper `1.21.0`, zap `1.28.0`, protobuf `1.36.12`, OpenTelemetry stable core `1.47.0` and the corresponding contrib/log packages are already latest. Upstream release endpoints were also checked for new major module paths.

Verified: `go mod tidy`, `go test ./...`, `go vet ./...`, `go build ./...`.

## 2026-10-21

Checked via the Go module proxy (`/@v/list` + `.info` release times), majors in scope; stable releases at least two weeks old.

### go.opentelemetry.io/otel, metric, trace, sdk, sdk/metric, otlptracegrpc, otlpmetricgrpc `v1.46.0 → v1.47.0`
### go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc `v0.71.0 → v0.72.0`
- Both released 2026-10-02 (the pair skipped on 2026-10-15 for being too young). 1.47.0: **first stable Logs API/SDK** (`otel/log`, `sdk/log` at v1.47.0; `otel.GetLoggerProvider`/`SetLoggerProvider`), `WithMaxExportBatchSize` for `PeriodicReader`, attribute value depth limit (default 64), a `NewPeriodicReader` data race fix, `WithDialOption` now overrides internal defaults in the OTLP gRPC exporters, endpoint-path handling fixes; removed the experimental `OTEL_GO_X_METRIC_EXPORT_BATCH_SIZE` (not used). 1.47.0-rc.1 dropped Go 1.25
- Pulled-in indirects: `otel/log` `v1.47.0`, `otlptrace` `v1.47.0`, `genproto/googleapis/{api,rpc}` pseudo-version `20260928230214-8a89bd6388cc`

### New: go.opentelemetry.io/otel/sdk/log `v1.47.0`, exporters/otlp/otlplog/otlploggrpc `v0.23.0`, contrib/bridges/otelzap `v0.21.0`
- Adopted the now-stable logs: `telemetry.Setup` also installs a `LoggerProvider` (batch processor → OTLP/gRPC, same resource `service.name=fate-bot`) and returns the zap logger teed into an `otelzap` core at the logger's own level, so the bot's logs reach Loki over OTLP — in docker-compose they didn't reach it at all before. Export errors still go to the stdout-only logger (they may be the log export failing), as does the telemetry shutdown warning. In minikube the bot's pod is excluded from the collector's `file_log` receiver, so lines aren't stored twice
- `TestSetupWithEndpointInstallsProviders` also checks the logger provider and that the extended logger keeps writing to the original core at its level; the disabled path returns the logger unchanged

### Docker image `alpine:3.21 → 3.24` (`Dockerfile`, `Dockerfile.dev`)
- Runtime base of the static binary; newest Alpine release

Checked and left unchanged: `telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`, `google.golang.org/grpc` `v1.84.0`, `google.golang.org/protobuf` `v1.36.12` — all latest. `go` directive `1.27.1`: `1.27.2` (2026-10-08) and `1.27.3` (2026-10-20) are too young — the next pass should pick up 1.27.2.

`go vet`, `gofmt`, `staticcheck@latest`, `go test ./...` pass; `buf lint`/`breaking` unaffected (no proto changes).

## 2026-10-15

New direct dependencies for telemetry (`internal/telemetry`, `otelgrpc` in `internal/grpcclient`, command spans/metrics in `internal/handler`) — the `OTEL_EXPORTER_OTLP_ENDPOINT` setting existed but nothing used it.

### go.opentelemetry.io/otel, otel/sdk, otel/sdk/metric, otel/metric, otel/trace — `v1.46.0` (otel, metric, trace, sdk, sdk/metric were indirect at `v1.44.0` via grpc)
### go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc, otlpmetric/otlpmetricgrpc — `v1.46.0` (new)
### go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc — `v0.71.0` (new)
- `v1.47.0` / `v0.72.0` exist but were released 2026-10-02, under two weeks old; `v1.46.0` / `v0.71.0` (2026-08-25/26) are the latest matching pair before that. `otelgrpc v0.71.0` requires `grpc v1.83.2`, so `google.golang.org/grpc` stays at `v1.84.0`
- Pulled-in indirects: `go.opentelemetry.io/proto/otlp` `v1.11.0`, `grpc-ecosystem/grpc-gateway/v2` `v2.30.0`, `cenkalti/backoff/v5` `v5.0.3`, `go.opentelemetry.io/auto/sdk` `v1.2.1`, `go-logr/logr` `v1.4.3 → v1.4.4`, `go-logr/stdr` `v1.2.2`, `google/uuid` `v1.6.0`, `cespare/xxhash/v2` `v2.3.0`, `genproto/googleapis/api` pseudo-version bump

`go vet`, `gofmt`, `staticcheck@latest` and `go test -race ./...` pass.

## 2026-09-25

Re-checked against the Go module proxy (`go list -m -u all`) and go.dev release info, per the user's request to check and update with majors in scope. No new major branches exist for any direct dependency.

### google.golang.org/grpc `v1.83.2 → v1.84.0`
- One minor release behind; `go.mod` for `v1.84.0` requires no toolchain bump beyond the current `go 1.27.1` directive

### google.golang.org/genproto/googleapis/rpc (indirect, pseudo-version)
- `v0.0.0-20260911204522-f61a6ca850bd → v0.0.0-20260921155816-b14227669459` — sync of generated `.pb.go` with latest googleapis proto definitions; this module only ever publishes pseudo-versions, no semver tags exist upstream

Direct dependencies otherwise unchanged (already latest): `telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`, `google.golang.org/protobuf` `v1.36.12`. `go` directive `1.27.1` confirmed still the newest stable release on go.dev. Other indirects unchanged: `fsnotify` `v1.10.1`, `go-viper/mapstructure/v2` `v2.5.0`, `pelletier/go-toml/v2` `v2.4.3`, `sagikazarmark/locafero` `v0.12.0`, `spf13/afero` `v1.15.0`, `spf13/cast` `v1.10.0`, `spf13/pflag` `v1.0.10`, `subosito/gotenv` `v1.6.0`, `go.uber.org/multierr` `v1.11.0`, `go.yaml.in/yaml/v3` `v3.0.5`, `golang.org/x/net` `v0.59.0`, `golang.org/x/sys` `v0.48.0`, `golang.org/x/text` `v0.42.0`.

`go build ./...` and `go test ./...` pass with no code changes.

## 2026-09-15

Re-checked against the Go module proxy (`@latest`/`@v/list`) and go.dev release info, per the user's request to check and update with majors in scope. No new major branches exist for any direct dependency.

### go directive `1.26.4 → 1.27.1`
- go.dev lists two current stable lines, `go1.27.1` and `go1.26.8`; picked the newest release. Not strictly required by any dependency (grpc-go and protobuf-go both declare lower minimums), but `golang.org/x/net`/`x/sys`/`x/text`'s latest tags all require `go 1.26.0`, so this keeps headroom for their next releases

### google.golang.org/grpc `v1.83.0 → v1.83.2`
- Two patch releases behind; `go.mod` for `v1.83.2` requires `go 1.25.0`, well under the toolchain bump above

### google.golang.org/protobuf `v1.36.11 → v1.36.12`
- One patch release behind

### golang.org/x/net (indirect) `v0.57.0 → v0.59.0`
### golang.org/x/sys (indirect) `v0.47.0 → v0.48.0`
### golang.org/x/text (indirect) `v0.40.0 → v0.42.0`
- Routine minor bumps, pulled in via `go get` + `go mod tidy`

### google.golang.org/genproto/googleapis/rpc (indirect, pseudo-version)
- `v0.0.0-20260803160001-6ac0973c030d → v0.0.0-20260911204522-f61a6ca850bd` — sync of generated `.pb.go` with latest googleapis proto definitions; this module only ever publishes pseudo-versions, no semver tags exist upstream

Direct dependencies otherwise unchanged (already latest): `telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`. Other indirects unchanged: `fsnotify` `v1.10.1`, `go-viper/mapstructure/v2` `v2.5.0`, `pelletier/go-toml/v2` `v2.4.3`, `sagikazarmark/locafero` `v0.12.0`, `spf13/afero` `v1.15.0`, `spf13/cast` `v1.10.0`, `spf13/pflag` `v1.0.10`, `subosito/gotenv` `v1.6.0`, `go.uber.org/multierr` `v1.11.0`, `go.yaml.in/yaml/v3` `v3.0.5`.

`go build ./...` and `go test ./...` pass with no code changes.

## 2026-08-06

Re-checked against the Go module proxy via `go list -m -u all`, per the user's request to check and update. No new major branches exist for any direct dependency (`telegram-bot-api/v5`, `spf13/viper`, `go.uber.org/zap`, `google.golang.org/grpc`, `google.golang.org/protobuf` all remain the newest major line, and all are already at their latest version). Ran `go get -u ./...` + `go mod tidy`.

### google.golang.org/genproto/googleapis/rpc (indirect, pseudo-version)
- `v0.0.0-20260729162451-... → v0.0.0-20260803160001-...` — sync of generated `.pb.go` with latest googleapis proto definitions

Direct dependencies unchanged (`telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`, `google.golang.org/grpc` `v1.83.0`, `google.golang.org/protobuf` `v1.36.11`). Other indirects also unchanged (`go.yaml.in/yaml/v3` `v3.0.5`, `golang.org/x/net` `v0.57.0`, `golang.org/x/sys` `v0.47.0`, `golang.org/x/text` `v0.40.0`). `go build ./...`, `go vet ./...`, and `go test ./...` all pass with no code changes.

## 2026-07-30

Re-checked against the Go module proxy via `go list -m -versions <module>` for each direct dependency, per explicit user request to include majors. No new major branches exist for any direct dependency (`telegram-bot-api/v5`, `spf13/viper`, `go.uber.org/zap`, `google.golang.org/grpc`, `google.golang.org/protobuf` all remain the newest major line). Ran `go get -u ./...` + `go mod tidy`.

### google.golang.org/grpc `v1.82.0 → v1.83.0`
- Routine minor bump — a stable `v1.83.0` was published since the last audit (`v1.82.1` was the newest at that time)

### go.yaml.in/yaml/v3 `v3.0.4 → v3.0.5` (indirect, via spf13/viper)
- Routine patch bump

### google.golang.org/genproto/googleapis/rpc (indirect, pseudo-version)
- `v0.0.0-20260706201446-... → v0.0.0-20260729162451-...` — sync of generated `.pb.go` with latest googleapis proto definitions

Direct dependencies otherwise unchanged (`telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`, `google.golang.org/protobuf` `v1.36.11`). `go build ./...`, `go vet ./...`, and `go test ./...` all pass with no code changes.

## 2026-07-10

Re-checked against the Go module proxy via `go list -u -m all`, per explicit user request to include majors this time. No new major branches exist for any direct dependency (`telegram-bot-api/v5`, `spf13/viper`, `go.uber.org/zap`, `google.golang.org/grpc`, `google.golang.org/protobuf` all remain the newest major line). Ran `go get -u` on all five direct deps + `go mod tidy`.

### golang.org/x/net `v0.56.0 → v0.57.0` (indirect)
- Routine sync of internal `golang.org/x` dependencies

### golang.org/x/sys `v0.46.0 → v0.47.0` (indirect)
- Routine sync

### golang.org/x/text `v0.39.0 → v0.40.0` (indirect)
- Routine sync

Direct dependencies (`telegram-bot-api/v5` `v5.5.1`, `spf13/viper` `v1.21.0`, `go.uber.org/zap` `v1.28.0`, `google.golang.org/grpc` `v1.82.0`, `google.golang.org/protobuf` `v1.36.11`) were already at their latest stable versions and unchanged. `go build ./...` and `go test ./...` pass with no code changes.

## 2026-07-07

Проверено против реального Go module proxy (`go list -m -u all`, `go list -m -versions <module>`) для всех прямых зависимостей (`telegram-bot-api/v5`, `spf13/viper`, `go.uber.org/zap`, `google.golang.org/grpc`, `google.golang.org/protobuf`). Явно проверено наличие новых major-веток по отдельным module path (`telegram-bot-api/v6`, `zap/v2`, `viper/v2`, `grpc/v2`, `protobuf/v2`) — ни один из этих путей не существует в module proxy, так что мажорных апгрейдов среди прямых зависимостей нет; все они уже на последней стабильной версии (`grpc` v1.82.0 — новее есть только `v1.83.0-dev`, pre-release, пропущен намеренно). `go get -u ./...` + `go mod tidy` подтянули обновления только по трём косвенным зависимостям.

### github.com/pelletier/go-toml/v2 `v2.4.2 → v2.4.3` (indirect, via spf13/viper)
- **Безопасность:** ограничена глубина вложенности массивов и inline-таблиц — предотвращает stack-overflow DoS при парсинге вредоносного TOML
- Исправлен паник при nil unexported embedded pointer — теперь возвращается ошибка вместо паники
- Исправлена некорректная генерация TOML для закомментированных multi-line значений
- Исправлена бесконечная рекурсия при рекурсивно вложенных embedded-структурах
- Гарантировано, что корневой `Unmarshaler` получает весь документ целиком
- Добавлена поддержка `RawMessage` marshal (unstable API)
- Улучшены сообщения об ошибках для некорректного размещения таблиц (позиция, ключ)
- Оптимизировано декодирование дат/времени (устранено boxing в интерфейсы)
- Источник: релиз-ноуты `github.com/pelletier/go-toml` на GitHub (tag v2.4.3)

### golang.org/x/text `v0.38.0 → v0.39.0` (indirect)
- Рутинное обновление — синхронизация внутренних golang.org/x зависимостей до последних тегированных версий. Изменений API/поведения в релиз-ноутах не указано.

### google.golang.org/genproto/googleapis/rpc (indirect, псевдо-версия)
- `v0.0.0-20260630182238-925bb5da69e7 → v0.0.0-20260706201446-f0a921348800`. Синхронизация сгенерированных `.pb.go` с последними proto-определениями googleapis; технических деталей содержимого коммита не проверял (как и в предыдущих записях, GitHub commit history для этого репозитория не даёт человекочитаемого changelog per pseudo-version).

### Без изменений (уже на последней доступной версии, включая проверку major-веток)
`github.com/go-telegram-bot-api/telegram-bot-api/v5` (v5.5.1, нет `/v6`), `github.com/spf13/viper` (v1.21.0, нет `/v2`), `go.uber.org/zap` (v1.28.0, нет `/v2`), `google.golang.org/grpc` (v1.82.0, нет `/v2`, только `v1.83.0-dev` pre-release), `google.golang.org/protobuf` (v1.36.11, нет `/v2`), `github.com/fsnotify/fsnotify`, `github.com/go-viper/mapstructure/v2`, `github.com/sagikazarmark/locafero`, `github.com/spf13/afero`, `github.com/spf13/cast`, `github.com/spf13/pflag`, `github.com/subosito/gotenv`, `go.uber.org/multierr`, `go.yaml.in/yaml/v3`, `golang.org/x/net`, `golang.org/x/sys`, `gopkg.in/check.v1`.

Ряд транзитивных модулей, попадающих в `go list -m -u all` (`cel.dev/expr`, `opentelemetry-operations-go/detectors/gcp`, `rogpeppe/go-internal`, `spiffe/go-spiffe/v2`, `go.opentelemetry.io/*`, `golang.org/x/mod`, `golang.org/x/tools`, `google.golang.org/genproto/googleapis/api`, `gopkg.in/check.v1` newer pre-release), не появляются в фактическом графе зависимостей `go.mod` этого модуля (тестовые/build-only транзитивные зависимости чужих go.sum, не используемые в `bot`) — `go mod tidy` не подтянул их, они не входят в реальный dependency graph бинарника.

### Проверка сборки
`go build ./...` — OK. `go vet ./...` — OK. `go test ./...` — все пакеты с тестами (`internal/config`, `internal/handler`) проходят. Изменений в коде для совместимости не потребовалось.

## 2026-07-03

Проверено против реального Go module proxy (`proxy.golang.org/<module>/@latest` и `@v/list`) для каждой зависимости в `go.mod` (прямой и косвенной). Мажорных апгрейдов не потребовалось — ни для одного модуля нет новой major-версии, совместимой с текущим кодом (`telegram-bot-api/v5` остаётся последней веткой, `go.uber.org/zap`, `github.com/spf13/viper` не имеют `/v2`).

### go directive `1.25.0 → 1.26.4`
- Обновлено до последнего стабильного релиза Go (проверено через `https://go.dev/dl/?mode=json`). Рутинное обновление тулчейна, без изменений API.

### google.golang.org/grpc `v1.81.1 → v1.82.0`
- Рутинное обновление минорной версии. Изменений в используемом коде (`bot/internal/grpcclient/`) не потребовалось — `go build ./...` и `go test ./...` проходят без модификаций.

### github.com/pelletier/go-toml/v2 `v2.3.1 → v2.4.2` (indirect, via spf13/viper)
- Рутинное обновление минорной версии.

### google.golang.org/genproto/googleapis/rpc (indirect)
- Псевдо-версия обновлена: `v0.0.0-20260610212136-7ab31c22f7ad → v0.0.0-20260630182238-925bb5da69e7`. Синхронизация сгенерированных `.pb.go` с последними proto-определениями googleapis; технических деталей содержимого коммита не проверял.

### Без изменений (уже на последней доступной версии)
`github.com/go-telegram-bot-api/telegram-bot-api/v5` (v5.5.1), `github.com/spf13/viper` (v1.21.0), `go.uber.org/zap` (v1.28.0), `google.golang.org/protobuf` (v1.36.11), `github.com/fsnotify/fsnotify` (v1.10.1), `github.com/go-viper/mapstructure/v2` (v2.5.0), `github.com/sagikazarmark/locafero` (v0.12.0), `github.com/spf13/afero` (v1.15.0), `github.com/spf13/cast` (v1.10.0), `github.com/spf13/pflag` (v1.0.10), `github.com/subosito/gotenv` (v1.6.0), `go.uber.org/multierr` (v1.11.0), `go.yaml.in/yaml/v3` (v3.0.4), `golang.org/x/net` (v0.56.0), `golang.org/x/sys` (v0.46.0), `golang.org/x/text` (v0.38.0).

### Проверка сборки
`go build ./...` — OK. `go test ./...` — все пакеты с тестами (`internal/config`, `internal/handler`) проходят. Изменений в коде для совместимости не потребовалось.

**Примечание:** CI (`bot.yml`) пинит `go-version: "1.25"` через `actions/setup-go`. После бампа `go` directive до `1.26.4` раннер должен автоматически подтянуть нужный тулчейн через `GOTOOLCHAIN=auto` (сеть в GitHub Actions доступна), но при желании стоит явно обновить пин в workflow до `"1.26"`, чтобы не полагаться на автозагрузку тулчейна в CI.

## 2026-06-11

### golang.org/x/net `v0.55.0 → v0.56.0`
- Дополнительные исправления безопасности в HTML-парсере; обновления QUIC-транспорта

### golang.org/x/sys `v0.45.0 → v0.46.0`
- Обновлены константы и syscall-определения; улучшена поддержка новых платформ

### golang.org/x/text `v0.37.0 → v0.38.0`
- Обновления Unicode-таблиц и локализации

### google.golang.org/genproto/googleapis/rpc (псевдо-версия обновлена)
- Синхронизация с последними proto-определениями googleapis

### go.uber.org/multierr `v1.10.0 → v1.11.0` (indirect)
- Исправление обработки пустых error-слайсов

## 2026-05-25

### google.golang.org/grpc `v1.81.0 → v1.81.1`
- **Безопасность (xDS/RBAC):** Исправлен обход авторизации, при котором URI/DNS SANs некорректно переходили к проверке Subject Distinguished Name. Теперь используется только первый непустой источник идентификации (соответствует gRFC A41)
- **OpenTelemetry:** Исправлена интерференция между клиентским и серверным RPC-контекстом в OTel-плагине — метрики и трейсы с одной стороны перезаписывали данные другой
- Патч-релиз; изменений API нет

### golang.org/x/net `v0.54.0 → v0.55.0`
- **Безопасность — HTML-парсер (несколько CVE):** Исправлена обработка дублирующихся атрибутов (CVE-2026-27136), проверка namespace в end-тегах «in body» (CVE-2026-42506), обработка fostered elements в foreign content (CVE-2026-42502), производительность Noah's Ark clause (CVE-2026-25680), экранирование `>` в DOCTYPE (CVE-2026-25681)
- **QUIC:** Исправлена логика нарезки буферов при перекрывающихся (повторно переданных) данных потока; исправлен `appendMaxDataFrame` (инкрементировал `sentLimit` вместо присвоения); добавлена happens-before синхронизация для предотвращения гонок данных
- **HTTP/2:** Восстановлены символы и методы, случайно утерянные при сборке под Go 1.27 (`WriteScheduler` и связанные константы)

### golang.org/x/sys `v0.44.0 → v0.45.0`
- **OpenBSD:** Добавлены `Readv`, `Writev`, `Preadv`, `Pwritev` через libc; реализация разделяется с Darwin
- **Windows:** Добавлены NT-сисколлы `NtSetEaFile`, `NtQueryEaFile`, `NtQueryInformationFile` — аналог Unix `Fsetxattr`/`Fgetxattr`
- **CPU feature detection:** Добавлено определение `LLACQ_SCREL`, `SCQ`, `DBAR_HINTS` для LoongArch64; определение расширения Zbc для RISC-V 64-bit
- **Linux kernel 7.0:** Обновлены константы и определения syscall до Linux 7.0 API
- Консолидирована реализация `readv`/`writev` между Linux, Darwin и OpenBSD

### google.golang.org/genproto/googleapis/rpc (псевдо-версия от 2026-05-11 → 2026-05-23)
- Автоматически перегенерированные `.pb.go`-файлы из последних proto-определений googleapis
- Включают: поддержку AutoQual cross-branch testing, синхронизацию Google API Expr v1alpha1, flexible CA для Memorystore Redis Cluster, обновления документационных комментариев
- Только технические обновления; новых Go API-поверхностей не добавлено
