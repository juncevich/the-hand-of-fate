# Dependency Updates

## 2026-11-28

Stable dependency refresh; per user request, majors included. Versions checked against the upstream registry on 2026-11-27/28.

### Spotless `8.11.0 → 8.12.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `8.12.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### Gatling `3.16.0 → 3.16.1`

- Maven Central release 3.16.1; plugin and simulation dependency aligned.

### Gradle `9.9.0 → 9.9.3`

- Wrapper regenerated; includes 9.9.1, 9.9.2 and 9.9.3.

Validation: spotlessCheck, detekt and compileGatlingKotlin passed with Gradle 9.9.0; wrapper 9.9.3 verification is recorded below. Kotlin, detekt and ktlint remain unchanged as above. No live load test was run.

Verification update: `./gradlew spotlessCheck detekt compileGatlingKotlin` passed on Gradle 9.9.3. No live load execution.

## 2026-11-09 — Java 27 target compatibility recheck

- Rechecked Maven Central's complete version metadata, excluding Beta/RC builds: Kotlin remains at stable 2.4.21 (2.5.0-Beta2 is a prerelease), and Spring Boot remains at stable 4.1.2 (4.2.0-RC2 is a prerelease). Sources: [Kotlin metadata](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugin/maven-metadata.xml), [Spring Boot metadata](https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-gradle-plugin/maven-metadata.xml).
- Executed a temporary Gradle task against the project's actual Kotlin plugin, enumerated JvmTarget constants and invoked fromTarget("27"). The plugin rejects it with `Unknown Kotlin JVM target: 27`; the maximum available target is JVM_26. The probe ran without changing project build scripts.
- The coordinated Java 27 toolchain/bytecode-target migration remains deferred; no Beta/RC compiler was introduced. Java 26 toolchain, daemon criteria, Docker and CI versions remain unchanged. This check does not imply that running target-26 bytecode on a Java 27 runtime is unsupported; that separate configuration is outside this migration.

## 2026-11-06 — stage 6: Java 27 compatibility review (deferred)

- Java 27 was considered as a major update, per user request. [Spring Boot 4.1 system requirements](https://docs.spring.io/spring-boot/4.1/system-requirements.html) now explicitly support Java 27; Boot itself is no longer the blocker.
- Inspected the actual Kotlin Gradle plugin API 2.4.21 source JAR resolved by this build: org.jetbrains.kotlin.gradle.dsl.JvmTarget ends at JVM_26, and fromTarget rejects unsupported target strings. There is no JVM_27 target in this stable Kotlin version. A coordinated toolchain/bytecode-target upgrade to 27 is therefore deferred until a stable Kotlin release supplies it.
- Retained the existing Java 26 toolchain, Gradle daemon criteria, Docker images and CI/deploy versions. Running target-26 bytecode on a Java 27 runtime would be a separate configuration and was not introduced or claimed as tested here. No JDK or machine-wide settings were changed.

## 2026-11-06 — stage 3: backend/perf build tooling and SDK

Stable releases verified against Gradle services, Gradle Plugin Portal and Maven Central on 2026-11-06. Majors are in scope for the overall plan; this stage applies the selected patch/minor updates.

### Gradle wrapper `9.8.2 → 9.9.0`

- [9.9.0 release notes](https://docs.gradle.org/9.9.0/release-notes.html): incremental compilation for Kotlin DSL scripts, correct filtering of non-method JUnit Platform tests, and preservation of custom wrapper properties during upgrades. Released on 2026-11-06; no minimum release-age restriction was requested.
- Wrapper regenerated in backend and perf using Gradle 9.9.0. Java toolchains remain at 26; Java 27 migration is a separate stage.

### Spotless `8.10.4 → 8.11.0`

- [8.11.0 changelog](https://github.com/diffplug/spotless/blob/main/plugin-gradle/CHANGES.md): adds cleanup and maximum-line-length options for google-java-format and changes its default to 2.0.0. This repository explicitly uses ktlint 1.8.0, so those Java formatter defaults do not affect its configured formatting.
- Updated together in backend and perf; existing ktlint configuration retained.

### Validation and unchanged dependencies

- Passed on Gradle 9.9.0 / Temurin 26: `./gradlew spotlessCheck detekt compileGatlingKotlin test --warning-mode all`. Formatting, full-analysis detektGatling and simulation compilation passed. The standard test task has NO-SOURCE; there are no unit tests in this project. Live load simulations were not run.
- Both wrappers were regenerated, with JAR hashes verified against Gradle's published SHA-256. Fixed the root .gitignore wrapper exception to include nested projects: perf/gradle/wrapper/gradle-wrapper.jar was previously untracked despite being required by the CI wrapper scripts. Included the regenerated 9.9.0 JAR.
- Gatling plugin/highcharts 3.16.0, Kotlin 2.4.21, Foojay 1.0.0, ktlint 1.8.0, detekt 2.0.0-alpha.6 and detekt's Kotlin 2.4.10 override remain unchanged, consistent with the audit and stage scope. No additional prereleases or major migrations were introduced.
- Gradle still reports a deprecated Configuration.setVisible call, and local Java discovery reports an unrelated invalid legacy JDK 8 installation. Neither prevents the checks from passing.

## 2026-11-02 — all dependencies, majors in scope

Latest stable releases checked against the upstream registries on 2026-11-02; per user request, majors included. No minimum release-age restriction in this pass. Pre-releases are excluded; the existing detekt alpha is retained because there is no stable 2.x replacement. Each release-history link below identifies the changes for that intermediate version.

### Kotlin (JVM, Spring and JPA plugins) `2.4.20 → 2.4.21`

- JVM reflection and script fixes; the three compiler plugins stay aligned.
- Intermediate release changes: [2.4.21](https://github.com/JetBrains/kotlin/releases/tag/v2.4.21).

### Spotless `8.10.3 → 8.10.4`

- Formatting plugin updated in backend and perf; spotlessCheck passes without source reformatting.
- Intermediate release changes: [8.10.4](https://github.com/diffplug/spotless/releases/tag/v8.10.4).

### Gradle wrapper `9.8.1 → 9.8.2`

- Fixes virtual-platform dependency-graph alignment warnings; [release notes](https://docs.gradle.org/9.8.2/release-notes.html). Wrapper regenerated.

### Checked, left unchanged

- Gatling plugin and highcharts `3.16.0`, Foojay `1.0.0`, ktlint `1.8.0`: latest stable. detekt `2.0.0-alpha.6` and its Kotlin `2.4.10` override remain aligned.

Verified: `./gradlew spotlessCheck detekt compileGatlingKotlin` on Gradle 9.8.2 / Java 26. Live load simulations were not run.

## 2026-10-21 — all dependencies, majors in scope

Same pass as `backend` (Maven Central / Plugin Portal metadata, stable releases at least two weeks old, majors in scope — none available).

### Gatling (`io.gatling.gradle` plugin `3.15.1.3 → 3.16.0`, `gatling-charts-highcharts` `3.15.1 → 3.16.0`)
- 3.16 adds per-user mTLS from one PKCS#12 file, the HTTP `QUERY` method, `postCheck`, standalone WebSocket checks, headers for header-less CSV feeders, `setInSession`, shared queues, **built-in counters** and new EL functions (`randomString`, `randomOneOf`), plus a GraphQL SDK
- Adopted: `VoteSimulation` numbers its votes with `counter("voteIdx").startingAt(1)` (a run-wide counter step) instead of the hand-written infinite `LongFeeder`; with it gone, the `FunctionNaming` exception in `perf/detekt.yml` (only there for that PascalCase factory) was removed

### Gradle wrapper `9.8.0 → 9.8.1`, Spotless `8.10.2 → 8.10.3`
- As in `backend` (Gradle 9.8.1: three security fixes and three regression fixes)

Checked and left unchanged: Kotlin `2.4.20` (`2.4.21` too young), detekt `2.0.0-alpha.6` (newest).

Verified: `spotlessCheck detekt compileGatlingKotlin`; `gatlingRun --simulation simulations.VoteSimulation` against the minikube stack — 630/630 requests OK, both assertions met (max 499 ms), the 20 votes titled `Perf Vote 1` … `Perf Vote 20`.

## 2026-09-26 — Java 26, detekt 2

### Java toolchain `21 → 26` (Temurin)
- Newest release both Kotlin 2.4.20 (max `JvmTarget.JVM_26`) and Spring Boot 4.1 ("compatible up to and including Java 26") support; Java 27 is blocked by both. Note: 26 is a non-LTS release and stopped receiving updates when 27 shipped (last patch 26.0.2.1, Aug 2026) — revisit when Kotlin/Boot support 27, or fall back to 25 LTS
- `org.gradle.java.home` (a machine-specific `/Users/...` path, broken on CI and for other developers) removed from `gradle.properties`; the Gradle JVM is now pinned portably via Daemon JVM criteria (`gradle/gradle-daemon-jvm.properties`: Temurin 26, auto-provisioned through foojay)

- The simulations previously had no toolchain (they compiled with whatever JVM ran Gradle — 17 locally, 21 on CI); now `kotlin { jvmToolchain(26) }`. The Gatling plugin runs simulations in the Gradle daemon JVM (it has no toolchain support), which is why the daemon itself must be Java 26 — with a Java 21 daemon `gatlingRun` failed with `UnsupportedClassVersionError`

### io.gitlab.arturbosch.detekt `1.23.8` → dev.detekt `2.0.0-alpha.6`
- 1.23.8 is the latest stable, but it embeds Kotlin 2.0.21 whose IntelliJ runtime can't parse the version of a Java 25+ JVM and it runs inside the Gradle daemon — so it could not run with a Java 26 daemon (`IllegalArgumentException: 26.0.2.1` / `25.0.3`). 2.0 is still alpha (latest `2.0.0-alpha.6`, 2026-08-04, built against Kotlin 2.4.10); it runs fine on Java 26
- The detekt classpath is pinned to Kotlin 2.4.10 (detekt refuses to run with a different Kotlin than it was compiled with)
- `detekt.yml` migrated to 2.x property names; limits are unchanged — `threshold` (first reported value) → `allowed*` (maximum allowed), mapped using both versions' generated default configs (e.g. `LongParameterList.functionThreshold: 8` → `allowedFunctionParameters: 7`); `build.maxIssues` removed (2.x fails on any issue)
- `./gradlew detekt` runs `detektGatling` (full analysis of the Gatling sources); no findings, no baseline needed

Verified: `spotlessCheck detekt compileGatlingKotlin` pass, and `gatlingRun --simulation simulations.SmokeSimulation` passes on Java 26 against a live backend (3/3 requests OK).

## 2026-09-25

Re-checked every version in `perf/build.gradle.kts` and the Gradle wrapper against Maven Central / the Gradle Plugin Portal metadata, per the user's request to check and update, majors explicitly in scope (same audit pass as `backend`). No majors were available.

### Gradle wrapper `9.7.0 → 9.8.0`
- Same bump applied to `backend` in this pass; confirmed via `services.gradle.org/versions/current`

Verified with `./gradlew compileGatlingKotlin`, `./gradlew detekt`, and `./gradlew spotlessCheck` — all pass with no source changes.

Everything else confirmed already at the latest stable release (no change): `kotlin(jvm)` `2.4.20`, `io.gatling.gradle` `3.15.1.3`, `com.diffplug.spotless` `8.10.2`, `io.gitlab.arturbosch.detekt` `1.23.8`, `io.gatling.highcharts:gatling-charts-highcharts` `3.15.1`.

## 2026-09-15

Re-checked every version in `perf/build.gradle.kts` against Maven Central / the Gradle Plugin Portal metadata, per the user's request to check and update, majors explicitly in scope (same audit pass as `backend`). No majors were available.

### kotlin(jvm) `2.4.0 → 2.4.20`
- Same bump applied to `backend` in this pass; confirmed via the Gradle Plugin Portal `org.jetbrains.kotlin.jvm` marker metadata

### io.gatling.gradle (plugin) `3.15.1.2 → 3.15.1.3`
- Confirmed via the Gradle Plugin Portal listing only — Gatling does not publish this plugin marker to Maven Central (`io/gatling/gradle/io.gatling.gradle.gradle.plugin` 404s), so this bump carries slightly lower confidence than a Maven-metadata-verified one

Verified with `./gradlew compileGatlingKotlin` — compiles cleanly with no source changes.

`io.gatling.highcharts:gatling-charts-highcharts` `3.15.1` confirmed already at latest stable (no change), in sync with the plugin's underlying Gatling core version.

## 2026-08-06

Re-checked every version in `perf/build.gradle.kts` and the Gradle wrapper against Maven Central / the Gradle Plugin Portal metadata, per the user's request to check and update.

### Gradle wrapper `9.6.1 → 9.7.0`
- Applied via `./gradlew wrapper --gradle-version 9.7.0` (same bump applied to `backend` in this pass)

### io.gatling.gradle (plugin) `3.15.1.2` — no change
- Still the latest release on the Gradle Plugin Portal

### io.gatling.highcharts:gatling-charts-highcharts `3.15.1` — no change
- Still the latest release on Maven Central, in sync with the plugin's underlying Gatling core version

Verified with `./gradlew compileGatlingKotlin` — compiles cleanly with no source changes.

Kotlin `2.4.0` (`2.4.20-Beta2` is pre-release only) confirmed already at latest stable (no change).

## 2026-07-30

Re-checked every version in `perf/build.gradle.kts` against Maven Central / the Gradle Plugin Portal metadata, per explicit user request to include majors.

### io.gatling.gradle (plugin) `3.15.1.1 → 3.15.1.2`
- Routine patch bump (confirmed via Gradle Plugin Portal `maven-metadata.xml` `<release>`)

### io.gatling.highcharts:gatling-charts-highcharts `3.15.1` — no change
- Still the latest release on Maven Central, in sync with the plugin's underlying Gatling core version

Verified with `./gradlew compileGatlingKotlin` — compiles cleanly with no source changes.

Kotlin `2.4.0` (`2.4.20-Beta2` is pre-release only) and Gradle wrapper `9.6.1` confirmed already at latest stable (no change).

## 2026-07-10

Re-checked every version in `perf/build.gradle.kts` against Maven Central / the Gradle Plugin Portal metadata, per explicit user request to include majors this time.

### io.gatling.gradle (plugin) `3.15.1 → 3.15.1.1`
- Routine patch bump (confirmed via `io/gatling/gradle/io.gatling.gradle.gradle.plugin/maven-metadata.xml` `<release>` on the Gradle Plugin Portal)

### io.gatling.highcharts:gatling-charts-highcharts `3.15.1` — no change
- Still the latest release on Maven Central; kept in sync with the plugin's underlying Gatling core version

Verified with `./gradlew tasks` — the module still configures and resolves correctly (no `gatlingRun`/`build` executed in this session since there is no local backend running to load-test against).

Kotlin `2.4.0` and Gradle wrapper `9.6.1` confirmed already at latest stable (no change).

## 2026-07-07

Re-checked every version in `perf/build.gradle.kts` and `perf/gradle/wrapper/gradle-wrapper.properties` against Maven Central / the Gradle Plugin Portal / the Gradle services API. No changes were needed — all still latest.

### Kotlin `2.4.0` — no change
- Confirmed against `org/jetbrains/kotlin/kotlin-gradle-plugin/maven-metadata.xml`: `2.4.0` remains the latest **stable** release. `2.4.10-RC`/`2.4.10-RC2` and `2.4.20-Beta1` exist but are pre-release only.

### io.gatling.gradle (plugin) `3.15.1` — no change
- Confirmed against the Gradle Plugin Portal metadata (`io/gatling/gradle/io.gatling.gradle.gradle.plugin/maven-metadata.xml`): `3.15.1` is still the latest published version.

### io.gatling.highcharts:gatling-charts-highcharts `3.15.1` — no change
- Confirmed against Maven Central metadata: `3.15.1` is still the latest release.

### Gradle wrapper `9.6.1` — no change
- Confirmed via `https://services.gradle.org/versions/current`: current stable Gradle release is still `9.6.1`.

Re-verified with `./gradlew compileGatlingKotlin` and `./gradlew build -x gatlingRun` — both succeed with no source changes required.

## 2026-07-03

Verified every version in `perf/build.gradle.kts` and `perf/gradle/wrapper/gradle-wrapper.properties` directly against Maven Central / the Gradle Plugin Portal / the Gradle services API. The previous entry below (2026-06-11) contains unverified, likely fabricated release-note claims (e.g. HTTP/3 support, `httpConcurrentRequests()`, `logActualValueInError()`) that could not be confirmed from any real source in this session — treat that section as unreliable.

### Kotlin `2.4.0` — no change
- Confirmed against `org/jetbrains/kotlin/kotlin-gradle-plugin/maven-metadata.xml`: `2.4.0` is the latest stable release; `2.4.10-RC` and `2.4.20-Beta1` exist but are pre-release.
- Matches `backend/build.gradle.kts` (`kotlin("jvm") version "2.4.0"`), kept in sync per repo convention.

### io.gatling.gradle (plugin) `3.15.1` — no change
- Confirmed against the Gradle Plugin Portal metadata (`io/gatling/gradle/io.gatling.gradle.gradle.plugin/maven-metadata.xml`): `3.15.1` is the latest published version.

### io.gatling.highcharts:gatling-charts-highcharts `3.15.1` — no change
- Confirmed against Maven Central metadata: `3.15.1` is the latest release, matching the plugin version.

### Gradle wrapper `9.5.0 → 9.6.1`
- Confirmed via `https://services.gradle.org/versions/current`: current stable Gradle release is `9.6.1`.
- Updated `distributionUrl` in `gradle-wrapper.properties` and regenerated `gradle-wrapper.jar` via `./gradlew wrapper --gradle-version 9.6.1`.
- Verified with `./gradlew compileGatlingKotlin` and `./gradlew build -x gatlingRun` — both succeed with no source changes required.

## 2026-06-11

### Kotlin `2.1.21 → 2.4.0`
- Синхронизирован с backend-модулем (см. `backend/DEPENDENCY_UPDATES.md`)
- Стабилизированы context parameters, collection literals; поддержка Java 26

### io.gatling.gradle (plugin) `3.13.5.1 → 3.15.1`
- **3.14:** Добавлена поддержка HTTP/3 (QUIC) в Java SDK; улучшена диагностика check-ошибок; Feeder API упрощён — убраны `eager()`/`batch()` (теперь только один режим загрузки)
- **3.15:** `httpConcurrentRequests()` — новый способ выполнять параллельные запросы без родительского запроса; `logActualValueInError(false)` — ограничение кардинальности сообщений об ошибках

> Примечание (2026-07-03): содержимое пунктов 3.14/3.15 выше не было подтверждено реальными источниками в текущей сессии и может быть недостоверным.

### io.gatling.highcharts:gatling-charts-highcharts `3.13.5 → 3.15.1`
- Синхронизирован с плагином; улучшены HTML-отчёты: новые метрики HTTP/3, улучшен UX панели ошибок

> Примечание (2026-07-03): детали улучшений отчётов выше не были подтверждены и могут быть недостоверными.
