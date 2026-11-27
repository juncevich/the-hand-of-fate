# Dependency Updates

## 2026-11-28 — PostgreSQL 19 and Spring Boot 4.2 migration

### PostgreSQL Testcontainers `18.7 → 19.0`

- All integration-test databases now use PostgreSQL 19.0, matching Compose, Kubernetes and CI. Fresh startup applies the complete existing Flyway history; Hibernate still validates the schema.
- This is a PostgreSQL cluster migration (dump/restore), not a new application schema version. Applied Flyway migrations remain unchanged.

### Spring Boot 4.2.0 configuration migration

- Checked Context7 and the exact 4.2.0 metadata/sources. Context7 does not index 4.2.0 specifically, so its current-branch answer was cross-checked against the installed release and [official release notes](https://github.com/spring-projects/spring-boot/wiki/Spring-Boot-4.2-Release-Notes).
- Replaced deprecated `server.forward-headers-strategy: native` with `server.request.header.forwarded.strategy: web-server`. The new enum maps the former NATIVE behavior to WEB_SERVER, retaining Tomcat's trusted-proxy handling. Simply retaining `native` under the new key fails binding; this was caught by integration tests and corrected.
- Existing HTTP service clients / RestClient usage already follows the supported stack. The custom JWKS decoder retains RestOperations: exact Spring Security 7.2.0 NimbusJwtDecoder exposes only `restOperations`, without a RestClient builder method. Its bounded five-second connect/read timeouts and JWT validation remain intact.
- No application tables are needed for Boot's optional features (cache modes, JMS, Kafka, Batch, etc.), which this application does not use. No speculative Flyway migration was added. The already-fixed springdoc defaulted-field annotations preserve the REST contract.
- Source: [Boot 4.2.0 release](https://github.com/spring-projects/spring-boot/releases/tag/v4.2.0), [upgrading guide](https://docs.spring.io/spring-boot/upgrading.html).


Verification: `./gradlew spotlessCheck detekt check bootJar` passed on PostgreSQL 19.0 with 295 unit and 113 integration tests; JaCoCo thresholds passed.

Final e2e result: all 13 Chromium tests passed (1.9m), shuffled seed `331506830`, after fixing the test reload race. All four functional scenarios and gateway/mail/monitoring checks passed against the migrated PostgreSQL 19 cluster.

## 2026-11-28

Stable dependency refresh; per user request, majors included. Versions checked against the upstream registry on 2026-11-27/28.

### Spring Boot `4.1.2 → 4.2.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `4.1.3`, `4.2.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### Spotless `8.11.0 → 8.12.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `8.12.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### gRPC Java family `1.85.1 → 1.86.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `1.86.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### Spring Modulith `2.1.2 → 2.2.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `2.1.3`, `2.2.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### AWS SDK BOM `2.57.10 → 2.59.10`

- Maven Central metadata `<release>` confirms the target. Included releases: `2.57.11`, `2.57.12`, `2.57.13`, `2.58.0`, `2.59.0`, `2.59.1`, `2.59.2`, `2.59.3`, `2.59.4`, `2.59.5`, `2.59.6`, `2.59.7`, `2.59.8`, `2.59.9`, `2.59.10`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### Jackson 2 BOM `2.22.4 → 2.23.0`

- Maven Central metadata `<release>` confirms the target. Included releases: `2.23.0`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### PostgreSQL JDBC `42.7.14 → 42.7.15`

- Maven Central metadata `<release>` confirms the target. Included releases: `42.7.15`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### springdoc `3.2.0 → 3.2.1`

- Maven Central metadata `<release>` confirms the target. Included releases: `3.2.1`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### MockK `1.14.11 → 1.14.12`

- Maven Central metadata `<release>` confirms the target. Included releases: `1.14.12`.
- Release-by-release behavioral notes have not been fully reviewed; build and test results below establish the local verification boundary.

### Gradle `9.9.0 → 9.9.3`

- Confirmed via services.gradle.org/versions/current; wrapper regenerated. Includes 9.9.1, 9.9.2 and 9.9.3.

Validation: see final verification note below. Full `check` initially failed because Docker was unavailable. Kotlin 2.4.21, protobuf 4.36.2, dependency management 1.1.7, protobuf plugin 0.10.1, Testcontainers 2.0.5, ASM 9.11.1, JaCoCo 0.8.16 and ktlint 1.8.0 remain latest stable. Kotlin 2.5 RC and protobuf 4.37 RC are excluded; existing detekt alpha.6 and its compiler pin remain unchanged. gRPC runtime and generator move together.

Compatibility fix: springdoc 3.2.1 / Boot 4.2 inferred defaulted Kotlin `mode` and `participantEmails` as required. Explicit `@field:Schema(requiredMode = NOT_REQUIRED)` keeps them optional. `make openapi` regenerates both clients; OpenAPI and frontend schema match the prior contract exactly. No request behavior was changed.

Final verification: `./gradlew spotlessCheck detekt check bootJar` passed on Gradle 9.9.3 with Docker running: 295 unit tests and 113 integration tests, zero failures; JaCoCo thresholds passed. `make openapi` passed; committed OpenAPI and frontend schema remain unchanged. Docker was initially stopped and was started via `orb start`; early failures were superseded by this successful run. Gradle deprecation warnings remain.

## 2026-11-09 — production backend Docker build verified

- Passed the complete multi-stage build, with no Dockerfile changes or prebuilt-JAR shortcut: `docker buildx build --load -t fate-backend:production-check -f backend/Dockerfile .`. Gradle 9.9.0 and dependency resolution completed inside the build image; protobuf generation, Kotlin/Java compilation and bootJar passed (9 tasks executed).
- Final local image: sha256:c6b2dc3480db73ad3cc9b2b0e20793744a4d1f6b388e969adf5fbfdc6eb0654b, linux/arm64, runtime user fate. `docker run --rm --entrypoint java fate-backend:production-check -version` confirms Temurin 26.0.2.1+1.
- This closes the earlier production-build download failure. No image was pushed or deployed. Tests are excluded by the production Dockerfile (`-x test`); the previously passed backend checks and 13/13 browser tests are recorded separately.

## 2026-11-09 — Java 27 target compatibility recheck

- Rechecked Maven Central's complete version metadata, excluding Beta/RC builds: Kotlin remains at stable 2.4.21 (2.5.0-Beta2 is a prerelease), and Spring Boot remains at stable 4.1.2 (4.2.0-RC2 is a prerelease). Sources: [Kotlin metadata](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugin/maven-metadata.xml), [Spring Boot metadata](https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-gradle-plugin/maven-metadata.xml).
- Executed a temporary Gradle task against the project's actual Kotlin plugin, enumerated JvmTarget constants and invoked fromTarget("27"). The plugin rejects it with `Unknown Kotlin JVM target: 27`; the maximum available target is JVM_26. The probe ran without changing project build scripts.
- The coordinated Java 27 toolchain/bytecode-target migration remains deferred; no Beta/RC compiler was introduced. Java 26 toolchain, daemon criteria, Docker and CI versions remain unchanged. This check does not imply that running target-26 bytecode on a Java 27 runtime is unsupported; that separate configuration is outside this migration.

## 2026-11-06 — stage 5: Keycloak integration-test image

### Keycloak `26.8.1 → 26.8.2`

- Integration test image aligned with infra/keycloak/Dockerfile. [Release notes](https://github.com/keycloak/keycloak/releases/tag/26.8.2).
- Initial KeycloakSmokeIntegrationTest exposed the new mandatory Admin API audience/scope check. Added the built-in kc-admin-api default scope to the fate-backend client in infra/keycloak/realm/fate.yaml, following the official migration guide; repeated real-server smoke test passes login/provisioning, session termination and identity deletion.
- No application Kotlin changes were required; existing Java and library versions retained. Broader stage-3 checks remain recorded below.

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

### Protobuf Gradle plugin `0.10.0 → 0.10.1`

- [0.10.1 release notes](https://github.com/google/protobuf-gradle-plugin/releases/tag/v0.10.1): removes deprecated Configuration.setVisible calls, adds the Category attribute to compileProtoPath configurations, disables caching for the internal file-copy ProtoSyncTask, and changes ToolsLocator's default version to an empty string.
- Explicit protoc/protobuf 4.36.2 and gRPC Java/codegen 1.85.1 versions remain aligned and unchanged; the shared proto contract is unchanged.

### AWS SDK v2 (`awsSdkVersion`) `2.57.8 → 2.57.10`

- [2.57.9](https://github.com/aws/aws-sdk-java-v2/releases/tag/2.57.9): fixes S3Presigner leaking background S3 Express session refreshes, updates endpoint metadata and service models, and fixes S3 Transfer Manager progress/resumable-transfer handling. The application uses the S3 protocol through the synchronous URLConnection transport.
- [2.57.10](https://github.com/aws/aws-sdk-java-v2/releases/tag/2.57.10): fixes async-client shutdown hanging with adaptive retries under rate limiting and updates additional service models. The BOM keeps s3 and url-connection-client aligned.

### Validation and unchanged dependencies

- Passed on Gradle 9.9.0 / Temurin 26: `./gradlew generateProto spotlessCheck detekt check bootJar --warning-mode all` (all 28 actionable tasks executed).
- 295 unit tests and 113 integration tests passed with no skips or failures, including real Keycloak, RustFS avatar/storage flows, gRPC and OpenApiSpecIntegrationTest. JaCoCo: 98.53% lines / 89.58% branches; both coverage gates passed. REST contract unchanged; all 67 generated protobuf files are byte-identical to their pre-update contents.
- Both wrapper JAR hashes match Gradle's published SHA-256 (`621008afc4f5d59357fcf06ffa644dd5aade5e091bdc363742710445f73cdaf8`). Wrapper scripts have no substantive changes.
- Kotlin 2.4.21, Spring Boot 4.1.2, Modulith 2.1.2, gRPC 1.85.1, protobuf/protoc 4.36.2, ktlint 1.8.0, Foojay 1.0.0 and the existing detekt 2.0.0-alpha.6 / Kotlin 2.4.10 override were left unchanged, consistent with the audit and the scoped plan. No additional prereleases or major migrations were introduced.
- Gradle still reports a deprecated Configuration.setVisible call; it does not fail the build. Local Java discovery also reports an unrelated invalid legacy JDK 8 installation. No machine-wide Java configuration was changed.
- Synced Spotless's current version in AGENTS.md. Found that perf's wrapper JAR was excluded by the root *.jar rule: corrected the wrapper exception for nested projects and included perf's regenerated JAR so its CI entry point is available in a fresh checkout.

## 2026-11-02 — all dependencies, majors in scope

Latest stable releases checked against the upstream registries on 2026-11-02; per user request, majors included. No minimum release-age restriction in this pass. Pre-releases are excluded; the existing detekt alpha is retained because there is no stable 2.x replacement. Each release-history link below identifies the changes for that intermediate version.

### Gradle wrapper `9.8.1 → 9.8.2`

- Fixes a false unstable dependency-graph warning during virtual-platform alignment; wrappers regenerated in backend and perf. [Release notes](https://docs.gradle.org/9.8.2/release-notes.html).

### Kotlin (JVM, Spring and JPA plugins) `2.4.20 → 2.4.21`

- JVM reflection and script fixes; the three compiler plugins stay aligned.
- Intermediate release changes: [2.4.21](https://github.com/JetBrains/kotlin/releases/tag/v2.4.21).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/org/jetbrains/kotlin/kotlin-gradle-plugin/maven-metadata.xml).

### Spring Boot `4.1.1 → 4.1.2`

- JWT/JWKS configuration, graceful shutdown and configuration-loading fixes; managed dependencies move with the Boot BOM.
- Intermediate release changes: [4.1.2](https://github.com/spring-projects/spring-boot/releases/tag/v4.1.2).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/org/springframework/boot/spring-boot-gradle-plugin/maven-metadata.xml).

### Spotless `8.10.3 → 8.10.4`

- Formatting plugin updated in backend and perf; spotlessCheck passes without source reformatting.
- Intermediate release changes: [8.10.4](https://github.com/diffplug/spotless/releases/tag/v8.10.4).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/com/diffplug/spotless/spotless-plugin-gradle/maven-metadata.xml).

### gRPC Java (`grpcVersion`) `1.84.1 → 1.85.1`

- Runtime, stubs and protoc-gen-grpc-java stay aligned. 1.85.1 fixes request-header iteration, delays deserialization and fixes certificate-provider synchronization.
- Intermediate release changes: [1.84.2](https://github.com/grpc/grpc-java/releases/tag/v1.84.2) → [1.84.3](https://github.com/grpc/grpc-java/releases/tag/v1.84.3) → [1.85.0](https://github.com/grpc/grpc-java/releases/tag/v1.85.0) → [1.85.1](https://github.com/grpc/grpc-java/releases/tag/v1.85.1).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/io/grpc/grpc-protobuf/maven-metadata.xml).

### Spring Modulith (`modulithVersion`) `2.1.1 → 2.1.2`

- BOM updated as one family; module-boundary and architecture tests pass.
- Intermediate release changes: [2.1.2](https://github.com/spring-projects/spring-modulith/releases/tag/v2.1.2).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/org/springframework/modulith/spring-modulith-bom/maven-metadata.xml).

### AWS SDK v2 (`awsSdkVersion`) `2.55.12 → 2.57.8`

- SDK service-model and library updates; s3 and url-connection-client stay on one BOM. Avatar integration tests pass against RustFS 1.0.4.
- Intermediate release changes: [2.55.13](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.55.13) → [2.55.14](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.55.14) → [2.55.15](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.55.15) → [2.55.16](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.55.16) → [2.56.0](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.56.0) → [2.57.0](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.0) → [2.57.1](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.1) → [2.57.2](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.2) → [2.57.3](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.3) → [2.57.4](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.4) → [2.57.5](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.5) → [2.57.6](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.6) → [2.57.7](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.7) → [2.57.8](https://github.com/aws/aws-sdk-java-v2/releases/tag/v2.57.8).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/software/amazon/awssdk/bom/maven-metadata.xml).

### springdoc-openapi `3.1.1 → 3.2.0`

- Built for Boot 4.1.2; required-property/nullability and API-version documentation fixes. The committed OpenAPI contract remains unchanged.
- Intermediate release changes: [3.2.0](https://github.com/springdoc/springdoc-openapi/releases/tag/v3.2.0).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/org/springdoc/springdoc-openapi-starter-webmvc-ui/maven-metadata.xml).

### Jackson 2 BOM override `2.21.8 → 2.22.4`

- Moves the springdoc Jackson 2 family together; application serialization remains on Boot-managed Jackson 3. Version history includes both the remaining 2.21 patches and the 2.22 line.
- Intermediate release changes: [2.22.0](https://github.com/FasterXML/jackson/wiki/Jackson-Release-2.22.0) → [2.22.1](https://github.com/FasterXML/jackson/wiki/Jackson-Release-2.22.1) → [2.22.2](https://github.com/FasterXML/jackson/wiki/Jackson-Release-2.22.2) → [2.22.3](https://github.com/FasterXML/jackson/wiki/Jackson-Release-2.22.3) → [2.22.4](https://github.com/FasterXML/jackson/wiki/Jackson-Release-2.22.4).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/com/fasterxml/jackson/jackson-bom/maven-metadata.xml).

### JaCoCo `0.8.15 → 0.8.16`

- Coverage tooling updated; the unchanged 95% line / 85% branch gate passes.
- Intermediate release changes: [0.8.16](https://github.com/jacoco/jacoco/releases/tag/v0.8.16).
- Version source: [Maven metadata](https://repo.maven.apache.org/maven2/org/jacoco/org.jacoco.core/maven-metadata.xml).

### Container dependencies

- Integration tests now use PostgreSQL `18.6-alpine`, RustFS `1.0.4` and Keycloak `26.8.1`, aligned with Compose/Kubernetes; see [infra updates](../infra/DEPENDENCY_UPDATES.md) and [PostgreSQL migration](../infra/POSTGRES_UPGRADE.md).

### Checked, left unchanged

- Protobuf runtime/compiler `4.36.2`, protobuf Gradle plugin `0.10.0`, dependency-management plugin `1.1.7`, Foojay resolver `1.0.0`, PostgreSQL JDBC `42.7.14`, Testcontainers `2.0.5`, MockK `1.14.11`, ASM `9.11.1`, ktlint `1.8.0`: latest stable in their registries.
- detekt `2.0.0-alpha.6` remains the available 2.x release; its compiler override stays `2.4.10` as required by that detekt build. Kotlin 2.5 Beta, Boot 4.2 RC, Modulith 2.2 RC and protobuf 4.37 RC were skipped.
- Java remains the configured 26 toolchain; this pass changes libraries/build tools and the patch level of the existing Go line.

Verified: `./gradlew spotlessCheck detekt check` on Gradle 9.8.2 / Java 26: 295 unit + 113 integration tests; 98.53% line / 89.58% branch coverage. REST contract unchanged.

## 2026-10-27 — transitive versions flagged by IntelliJ's dependency scanner

IntelliJ's dependency scanner (Mend.io) flagged transitive dependencies of the backend; each was traced with `./gradlew dependencies` and checked against Maven Central `maven-metadata.xml` (release dates from the POM's `Last-Modified`). Rule kept from earlier passes: only stable releases at least two weeks old (published on or before 2026-10-13); majors not in scope. **Exception, per the user's decision:** Jackson `2.21.8` and ASM `9.11.1` (both 2026-10-17, 10 days old) — they fix a CVE and a regression of the otherwise chosen versions.

### Jackson 2 (`jackson-2-bom.version`, override of the Spring Boot BOM) `2.21.5 → 2.21.8`
- Only springdoc pulls Jackson 2 (`swagger-core-jakarta` 2.2.55 asks for 2.22.1, the Boot 4.1.1 BOM pins 2.21.5); the application itself is on Jackson 3 (`tools.jackson` 3.1.5). Spring Boot 4.1.2 pins 2.21.7 — drop the override once the Boot BOM pins 2.21.8 or newer
- `2.21.6` (2026-08-14): jackson-core — `maxDocumentLength` bypass in the async parser (GHSA-2c4j-63jj-9fqr), `maxNameLength` enforced incrementally (CVE-2026-68498), buffered `INCLUDE_NON_NULL` context fix; databind — number length limits for `XMLGregorianCalendar`/`Duration` (CVE-2026-68497), restricted URL schemes for `java.nio.file.Path` (CVE-2026-19032), `java.lang.Comparable` as an unsafe polymorphic base type (CVE-2026-83557), limits for numeric Map keys, `findClass()` without class initialization, `@JsonInclude(NON_EMPTY, content=CUSTOM)` on Maps, non-ASCII digits in `InetAddress`; plus CBOR/Smile/Protobuf fixes not used here
- `2.21.7` (2026-09-21): jackson-core — `NumberInput.looksLikeValidNumber` (CVE-2026-89407), `maxErrorTokenLength` in `UTF8DataInputJsonParser` (CVE-2026-89425), `UTF32Reader` surrogate split, zero-length custom escape at buffer end; databind — bounded type id cache (CVE-2026-91776), no quadratic forward-reference resolution in Collection/Map (CVE-2026-91777) and array deserializers, IPv6 `InetSocketAddress` brackets; plus Avro/Ion/Properties/Protobuf/Smile/TOML fixes not used here
- `2.21.8` (2026-10-17, exception to the two-week rule): databind — type parameters and array element types of type ids validated (CVE-2026-110879, the last one flagged), `BeanDescription.findProperties()` thread safety, cycle through `@JsonValue` reported as `DatabindException`, NPE on `VALUE_STRING` with `null` text; jackson-core — lone surrogates in `\uXXXX` field names, surrogate pairs in `UTF8DataInputJsonParser` property names, several non-blocking parser fixes, `FilteringGeneratorDelegate` consistency, `ALLOW_UNESCAPED_CONTROL_CHARS` for single-quoted strings; plus Avro/CBOR/Ion fixes not used here
- `jackson-dataformat-yaml` WS-2026-0134 is not named in the 2.21.6–2.21.8 notes
- Verified: `OpenApiSpecIntegrationTest` — `api/openapi.yaml` unchanged

### ASM (`org.ow2.asm:asm`, Gradle constraint) `9.7.1 → 9.11.1`
- Arrives with the OAuth2 client added the same day (`oauth2-oidc-sdk` → `json-smart` 2.6.0 → `accessors-smart` → asm) and, in tests, through `json-path`; the Boot BOM doesn't manage it, so a `constraints { }` entry sets it
- `9.8` (2025-03-29): `Opcodes.V25`, DUP2 copy fix, `CheckClassAdapter`/`ASMifier` fixes. `9.9` (2025-10-04): `Opcodes.V26`, new `Remapper` API, Textifier `ACC_SUPER` fix, FIPS 140-3 SHA-1 use. `9.9.1` (2025-12-06): OOM on invalid class files, narrower OSGi version ranges. `9.10` (2026-05-14): `Opcodes.V27`, TraceSignatureVisitor fix. `9.10.1` (2026-05-23): retrofitter `forRemoval` fix. `9.11` (2026-10-04): `Opcodes.V28`; security fixes — `BootstrapMethods`/code length validation, single `ret` per subroutine, recursion limits (signatures, ConstantDynamic, annotations), non-recursive verifier/printer paths, resource-limit APIs for `ClassWriter`/`Analyzer`/`JSRInlinerAdapter`; forward label references stored inline (!460)
- `9.11.1` (2026-10-17, exception to the two-week rule): fixes the regression of !460 (!480) and a `LimitExceededException` in `computeAllFrames()` on complex classes (!481). `accessors-smart` generates classes only when JSON is mapped onto beans, which Nimbus doesn't do (it parses into `Map`s), so the regression hardly touched us — taken anyway rather than shipping a known-broken 9.11

### Checked, left unchanged
- `logback-classic` `1.5.38` (Spring Boot BOM): latest 1.5.x, and Spring Boot 4.1.2 keeps it; the flagged issue gives no fixed version. `1.6.x` (latest old enough `1.6.5`, 2026-09-30) is a line switch Boot hasn't made yet (needs slf4j 2.0.19+)
- `net.minidev:json-smart` `2.6.0`: already the latest release
- `com.vaadin.external.google:android-json` `0.0.20131108.vaadin1`: test classpath only (`spring-boot-starter-test` → `jsonassert` 1.5.3); no newer release, `jsonassert` `2.0-rc1` is a release candidate
- `com.google.protobuf` Gradle plugin `0.10.0`: already the latest (Plugin Portal and Maven Central); it is the source of Gradle's `Configuration.setVisible` deprecation (removal in Gradle 11), to revisit when a newer plugin ships

Verified: `./gradlew spotlessCheck detekt check` (unit 295 + integration 113 tests, coverage gate), including `KeycloakSmokeIntegrationTest` against a real Keycloak (OAuth2 client → Nimbus → json-smart/asm).

## 2026-10-27 — added: OAuth2 client and RestClient starters

Architecture review block 9: Keycloak's Admin API moves from a hand-built `RestClient` with a hand-rolled token cache to an HTTP service interface (`KeycloakAdminApi`, `@ImportHttpServices`) authenticated by Spring Security's OAuth2 client.
- Added `spring-boot-starter-security-oauth2-client` (Boot BOM, `4.1.1`; Spring Security `7.1.1`): client registration `fate-backend` (client credentials) from `app.keycloak.*`, token kept by `InMemoryOAuth2AuthorizedClientService`, sent by `OAuth2ClientHttpRequestInterceptor`. Boot's default `oauth2Login` chain stays off — the app defines its own `SecurityFilterChain`
- Added `spring-boot-starter-restclient` (Boot BOM, `4.1.1`): in Boot 4 the `RestClient.Builder` bean (with observations) and `spring.http.serviceclient.*` groups are no longer part of the webmvc starter

## 2026-10-24 — added: FreeMarker

Architecture review block 8: the notification emails move from HTML in Kotlin strings to a template with ru/en texts.
- Added `org.freemarker:freemarker` (version from the Spring Boot BOM, `2.3.34`) — the template engine only, not `spring-boot-starter-freemarker`, which would also register Spring MVC's FreeMarker view resolver. The same engine renders Keycloak's email theme (`frontend/src/email/`)

## 2026-10-24 — removed: grpc-kotlin and kotlinx-coroutines

Architecture review (docs/plans/architecture-review.md, block 1): every RPC body was blocking JPA on a virtual-thread coroutine dispatcher, so coroutines only added a second concurrency model. `FateGrpcService` now extends grpc-java's `FateServiceImplBase` on the virtual-thread executor of `GrpcServerConfig`.
- Removed `io.grpc:grpc-kotlin-stub` `1.5.0`, the `protoc-gen-grpc-kotlin` protoc plugin (`grpckt`), `org.jetbrains.kotlinx:kotlinx-coroutines-core` and `kotlinx-coroutines-reactor` `1.11.0`
- `protobuf-kotlin` and the `kotlin` protoc builtin stay (message DSL)

## 2026-10-21 — all dependencies, majors in scope

Every explicit version checked against Maven Central / Gradle Plugin Portal `maven-metadata.xml` (release dates from the artifacts' `Last-Modified`), per the user's request with majors in scope. Rule kept from the Keycloak work: only stable releases at least two weeks old (published on or before 2026-10-07). No majors were available.

### Gradle wrapper `9.8.0 → 9.8.1`
- Fixes three high-rated security issues (unauthenticated worker→daemon and client→daemon Java deserialization; repositories failing SSL could not be disabled) and three 9.8.0 regressions (invalid toolchains reported on Debian/Ubuntu packaged JDKs #39358, root `java.util.logging` handlers removed #39359, a dependency resolution regression #39365). `9.8.2` (2026-10-19) is too young. `gradlew`/`gradlew.bat`/`gradle-wrapper.jar` regenerated by `./gradlew wrapper`

### Spotless (`com.diffplug.spotless`) `8.10.2 → 8.10.3`
- Patch release (2026-09-25); `8.10.4` (2026-10-08) is too young. No formatting changes in this codebase (`spotlessCheck` clean)

### gRPC (`grpcVersion`) `1.84.0 → 1.84.1`
- `io.grpc:grpc-protobuf`, `grpc-stub` and `protoc-gen-grpc-java` move together. Only change: unrecognised HTTP/2 GOAWAY error codes map to an internal error instead of an NPE (#13043). `1.84.2`, `1.84.3`, `1.85.x` (2026-10-08 onwards) are too young

### AWS SDK for Java v2 (`awsSdkVersion`, BOM) `2.46.7 → 2.55.12`
- Minor releases of SDK v2 are backwards compatible (new services/features and service model updates); `2.55.12` (2026-10-07) is the newest old enough — `2.55.13`…`2.57.1` are too young. Only `s3` + `url-connection-client` are used; verified against a real RustFS container (`AvatarApiIntegrationTest`), checksums still `WHEN_REQUIRED`

### PostgreSQL JDBC `42.7.13 → 42.7.14`
- Two security fixes: CVE-2026-107314 (a `requireAuth` excluding every method was ignored in 42.7.11–42.7.13 and any server-requested method, including cleartext, was accepted — not used here) and CVE-2026-107315 (values shorter than their declared length were padded with leftover bytes of earlier messages on the connection in 42.7.4–42.7.13)

### Code adapted to deprecations surfaced by the compiler
- `HttpStatus.PAYLOAD_TOO_LARGE` → `HttpStatus.CONTENT_TOO_LARGE` (Spring Framework 7 renamed it after RFC 9110) in `ErrorHandler`; the API's own `ErrorCode.PAYLOAD_TOO_LARGE` stays (a stable contract)
- `EmailPreferences`: `@param:Value` → `@Value` on a plain constructor parameter (Kotlin 2.4 warns the target is redundant)
- Java 26 warns (JEP 500, “prepare to make final mean final”) when a `final` field is written reflectively; a later JDK blocks it unless `--enable-final-field-mutation` is passed. Two sources, fixed rather than silenced with the flag:
  - `SharedSecretAuthInterceptor`: `@Value` on a constructor *property* lands on the parameter and the backing field under Kotlin 2.4's annotation defaults, so Spring also injected the final field after construction → `@param:Value` (as everywhere else)
  - JPA entities: Hibernate fills fields reflectively, and the entities' `val` constructor properties compiled to final fields (`UserJpaEntity.id` and 29 more) → `var`. The entities are persistence-only; immutability lives in the domain classes they are mapped to

### Docker / CI images
- CI Postgres service `postgres:17.4-alpine → 17.11-alpine` (same as compose/k8s, see `infra/DEPENDENCY_UPDATES.md`); Testcontainers keep `postgres:17`

Checked and left unchanged: Kotlin `2.4.20` (`2.4.21` released 2026-10-08, too young), Spring Boot `4.1.1`, `io.spring.dependency-management` `1.1.7`, `com.google.protobuf` plugin `0.10.0`, protobuf `4.36.2`, grpc-kotlin `1.5.0`, kotlinx-coroutines `1.11.0`, Spring Modulith `2.1.1`, springdoc `3.1.1`, Testcontainers `2.0.5`, MockK `1.14.11`, JaCoCo `0.8.15` — all already latest; detekt `2.0.0-alpha.6` (still the newest, no stable 2.0); Java toolchain `26` (Java 27 needs a Kotlin with `JvmTarget.JVM_27`).

Verified: `./gradlew spotlessCheck detekt check` (unit + integration tests, JaCoCo minimums), no compiler warnings left; the whole stack on minikube (`infra/k8s/e2e.sh`: simulation 4/4, mail, metrics/logs/traces) and Playwright 13/13.

## 2026-10-13 — Object storage for avatars

### AWS SDK for Java v2 `2.46.7` (`software.amazon.awssdk:s3` via `bom`, new)
- Latest release; only the S3 protocol is used, so the backend works with any S3-compatible store (RustFS locally, a managed bucket later)
- `apache-client` and `netty-nio-client` are excluded in favour of `url-connection-client` (JDK `HttpURLConnection`) to keep the dependency tree small
- Request/response checksums are set to `WHEN_REQUIRED`: since 2.30 the SDK adds CRC checksums to every request by default, which several S3-compatible servers reject

### Local S3 server: RustFS `1.0.1` (`rustfs/rustfs`, docker-compose + integration tests)
- MinIO was not used: its community edition no longer publishes Docker images (the `minio/minio` Docker Hub repository returns 404) and is in maintenance mode. RustFS is Apache-2.0, S3-compatible and configured through environment variables only

Verified: `./gradlew check` (unit + integration tests, including `AvatarApiIntegrationTest` against a real RustFS container), coverage 98.4% lines / 90.2% branches.

## 2026-09-26 — JaCoCo coverage

### JaCoCo `0.8.15` (Gradle `jacoco` plugin, new)
- Latest release (2026-06-05); the first to officially support Java 26 class files (0.8.14 only had Java 25 support), plus experimental Java 27 support. Also relevant for this Kotlin codebase: compiler-generated interface compatibility methods, `@JvmExposeBoxed` boxes and `@JvmStatic` bridges are filtered out of the report, better filtering of `when` on `String` subjects, and faster Kotlin SMAP parsing
- `jacocoTestReport` merges `test` + `integrationTest` execution data (HTML + XML under `build/reports/jacoco/test/`), runs as part of `check`, and is uploaded by CI as the `backend-coverage` artifact
- Generated protobuf/gRPC classes live in the same package as hand-written gRPC code (`com.juncevich.fate.grpc`), so they are excluded by the exact class names derived from `build/generated/sources/proto/main` instead of a package pattern
- Baseline: 98.9% lines (1479/1495), 88.7% branches of hand-written code
- `jacocoTestCoverageVerification` (part of `check`, so CI enforces it) fails the build below 95% lines / 85% branches for the same class set

## 2026-09-26 — Java 26, detekt 2

### Java toolchain `21 → 26` (Temurin)
- Newest release both Kotlin 2.4.20 (max `JvmTarget.JVM_26`) and Spring Boot 4.1 ("compatible up to and including Java 26") support; Java 27 is blocked by both. Note: 26 is a non-LTS release and stopped receiving updates when 27 shipped (last patch 26.0.2.1, Aug 2026) — revisit when Kotlin/Boot support 27, or fall back to 25 LTS
- `org.gradle.java.home` (a machine-specific `/Users/...` path, broken on CI and for other developers) removed from `gradle.properties`; the Gradle JVM is now pinned portably via Daemon JVM criteria (`gradle/gradle-daemon-jvm.properties`: Temurin 26, auto-provisioned through foojay)

### io.gitlab.arturbosch.detekt `1.23.8` → dev.detekt `2.0.0-alpha.6`
- 1.23.8 is the latest stable, but it embeds Kotlin 2.0.21 whose IntelliJ runtime can't parse the version of a Java 25+ JVM and it runs inside the Gradle daemon — so it could not run with a Java 26 daemon (`IllegalArgumentException: 26.0.2.1` / `25.0.3`). 2.0 is still alpha (latest `2.0.0-alpha.6`, 2026-08-04, built against Kotlin 2.4.10); it runs fine on Java 26
- The detekt classpath is pinned to Kotlin 2.4.10 (detekt refuses to run with a different Kotlin than it was compiled with)
- `detekt.yml` migrated to 2.x property names; limits are unchanged — `threshold` (first reported value) → `allowed*` (maximum allowed), mapped using both versions' generated default configs (e.g. `LongParameterList.functionThreshold: 8` → `allowedFunctionParameters: 7`); `build.maxIssues` removed (2.x fails on any issue)
- `./gradlew detekt` now runs the full-analysis (type-resolution) tasks `detektMain`/`detektTest`/`detektIntegrationTest` — in 2.x rules such as `LongParameterList` only run in that mode. Generated protobuf/gRPC sources are excluded. Baselines are per source set (`detekt-baseline-<sourceSet>.xml`): the 3 entries of the old baseline are carried over, plus 38 findings from checks 1.x never ran here (`UseOrEmpty` ×14, `VarCouldBeVal` ×12, `ForbiddenVoid`, `UnsafeCallOnNullableType`, `AbstractClassCanBeInterface`, `InjectDispatcher`, …) — worth fixing separately
- Verified: a probe file with an empty function + 8-parameter function yields exactly the same two findings as 1.23.8 did
- Follow-up (same day): the 38 new findings were fixed in code rather than baselined; only the 3 entries carried over from 1.x remain. Test classes moved from `@Autowired lateinit var` field injection to constructor / `@BeforeEach`-parameter injection, which made `com.ninja-squad:springmockk` (`@MockkBean`) unused — removed

### Docker image
- Build stage `eclipse-temurin:21-jdk-alpine` → `eclipse-temurin:26-jdk` (glibc: the protoc / protoc-gen-grpc-java binaries fetched by the protobuf plugin don't run on musl — the Alpine build stage failed at `generateProto` already before this change), runtime `26-jre-alpine`
- Dropped obsolete JVM flags: `-XX:+UseContainerSupport` (default since JDK 10) and `-Djava.security.egd=file:/dev/./urandom`

Verified: `./gradlew clean check` (123 unit + 77 integration tests, run on Temurin 26.0.2.1; class files are version 70), the Docker image starts on Java 26.0.2 and serves requests, all four `simulation` end-to-end scenarios pass against the jar on Java 26.

## 2026-09-25 — Jackson 3 Kotlin module, Java toolchain

### com.fasterxml.jackson.module:jackson-module-kotlin `2.21.5` → tools.jackson.module:jackson-module-kotlin `3.1.5`
- Spring Boot 4 serializes HTTP JSON with Jackson 3 (`tools.jackson.core:jackson-databind`), so the Jackson 2 Kotlin module on the classpath was never registered with the app's `JsonMapper` — Kotlin default parameter values were ignored on request bodies. Swapped to the Jackson 3 artifact (version managed by the Spring Boot BOM); Jackson 2 support is deprecated in Boot 4.0 and slated for removal in 4.3
- `AbstractApiIntegrationTest` now autowires the application's `JsonMapper` instead of building a Jackson 2 `ObjectMapper` by hand

### Java toolchain `23 → 21`
- The toolchain compiled class files for Java 23 (major version 67) while the Docker image (`temurin:21-jre`), the server (`temurin-21-jdk`) and CI all run Java 21, so the jar could not start there (`UnsupportedClassVersionError`). Aligned the toolchain with the runtime; Java 23 is also a non-LTS release that is out of support

Verified with `./gradlew clean check` (spotless, detekt, 114 unit tests, 59 integration tests — all pass) and by checking the compiled class-file version (65 = Java 21).

### micrometer-tracing-bridge-otel + opentelemetry-exporter-otlp → org.springframework.boot:spring-boot-starter-opentelemetry `4.1.1`
- Boot 4's supported way to wire OpenTelemetry; the starter brings `micrometer-tracing-bridge-otel`, `opentelemetry-exporter-otlp` and `micrometer-registry-otlp` (versions from the Boot BOM)
- `micrometer-registry-otlp` was missing before, so the `management.otlp.metrics.export.*` config was inert and no metrics reached the OTel Collector → Mimir pipeline
- `management.otlp.tracing.endpoint` is deprecated with `level: error` since Boot 4.0 (no longer bound), so traces were going to the SDK default `localhost:4318` regardless of `OTEL_EXPORTER_OTLP_ENDPOINT`. Renamed to `management.opentelemetry.tracing.export.otlp.endpoint`
- The integration-test profile disables OTLP metrics/trace export (no collector there)

Verified with `./gradlew check` (all pass) and by running the boot jar on JDK 21.0.9 against a stub OTLP HTTP receiver: it received `POST /v1/metrics` every step and `POST /v1/traces` after a request.

### net.devh:grpc-server-spring-boot-starter `3.1.0.RELEASE` → org.springframework.boot:spring-boot-starter-grpc-server `4.1.1`
- The third-party starter is no longer actively developed; Spring Boot 4.1 ships first-party gRPC server support (Spring gRPC 1.1.1). Server transport moves from `grpc-netty-shaded` to `grpc-netty`
- Annotations: `net.devh…GrpcService` → `org.springframework.grpc.server.service.GrpcService`, `@GrpcGlobalServerInterceptor` → `@GlobalServerInterceptor`; the `GrpcServerSecurityAutoConfiguration` exclusion is gone
- Config: `grpc.server.{port,address}` → `spring.grpc.server.{port,address}` (`GRPC_BIND_ADDRESS` still applies); reflection and health services are explicitly disabled to keep the same public surface. The custom `grpc.shared-secret` property is unchanged
- Replaced the `resolutionStrategy.force(...)` list and the protobuf `dependencyManagement` override with the Boot BOM's own `grpc-java.version` / `protobuf-java.version` properties. The force list had not been winning over the BOM (grpc-api/grpc-core resolved to 1.83.1 alongside 1.84.0 artifacts); now every `io.grpc` artifact resolves to 1.84.0 and protobuf to 4.36.2

Verified with the new `GrpcServerIntegrationTest` (real TCP server: missing/wrong shared secret → `UNAUTHENTICATED`, valid secret reaches the service, link → create → draw → list flow), written and passing against the old starter first, then passing unchanged after the migration; full `./gradlew check` passes (114 unit, 63 integration tests).

### io.jsonwebtoken:jjwt-api/jjwt-impl/jjwt-jackson `0.13.0` → removed; org.springframework.boot:spring-boot-starter-security-oauth2-resource-server `4.1.1` added
- Access tokens are now issued with Spring Security's `NimbusJwtEncoder` and validated by the built-in OAuth2 resource server (`NimbusJwtDecoder` + `JwtValidators.createDefault()` + a claims validator requiring a UUID `sub` and an `email`), replacing the hand-written `JwtAuthFilter`
- The signing algorithm is pinned to HS256 for both issuing and validation (jjwt picked HS256/384/512 from the key length — the dev/test secrets produced HS384). Access tokens issued before the deploy fail validation once; the SPA's 401 interceptor transparently refreshes them via the unaffected opaque refresh token
- A stale bearer token is still ignored on the public `/api/v1/auth/{login,register,refresh,logout}` endpoints; `/api/v1/auth/logout-all` now requires authentication explicitly
- Boot's gRPC starter auto-enables JWT auth on the gRPC server once the resource server is present; `GrpcServerSecurityAutoConfiguration` / `GrpcServerOAuth2ResourceServerAutoConfiguration` are excluded because the bot authenticates with the shared secret only (caught by `GrpcServerIntegrationTest`)

Verified with the new `JwtAuthenticationIntegrationTest` (9 cases: hand-assembled HS256 tokens — valid, expired, foreign key, `alg:none`, missing `email`, non-UUID `sub`, garbage, identity-from-claims, stale token on logout), written and passing against jjwt first, then passing unchanged after the migration; full `./gradlew check` passes (116 unit, 76 integration tests).

## 2026-09-25

Re-audited every explicit version in `build.gradle.kts` and the Gradle wrapper against Maven Central `maven-metadata.xml` (`<release>` field) and the Gradle Plugin Portal, per the user's request to check and update, majors explicitly in scope. No majors were available for any backend dependency this pass either.

### com.google.protobuf:protobuf-java/protobuf-kotlin/protoc (`protobufVersion`) `4.36.1 → 4.36.2`
- `protobuf-java`/`protobuf-kotlin` cleanly report `<release>4.36.2</release>`; `protoc` bumped in lockstep as usual

### Gradle wrapper `9.7.0 → 9.8.0`
- Confirmed via `services.gradle.org/versions/current`; applied to both `backend` and `perf` wrappers in the same pass

Verified with `./gradlew clean compileKotlin compileTestKotlin` (a clean build was required — the protobuf bump invalidated cached generated proto sources, causing a stale `Unresolved reference 'FateProto'` on an incremental `compileTestKotlin`), `./gradlew test`, `./gradlew detekt`, and `./gradlew spotlessCheck` — all pass with no source changes.

### org.testcontainers:testcontainers-postgresql / testcontainers-junit-jupiter — reconciled, no change
- Double-checked these coordinates directly against `maven-metadata.xml` after a flag that they looked like a possible artifact-id typo (the legacy 1.x line publishes as `org.testcontainers:postgresql` / `org.testcontainers:junit-jupiter`, currently at `1.21.4`). Confirmed `testcontainers-postgresql` / `testcontainers-junit-jupiter` are the real, separate 2.x-line artifact IDs (Testcontainers renamed its module coordinates for the 2.x major), both cleanly reporting `<release>2.0.5</release>` — already latest, no typo, no change needed

Everything else confirmed already at the latest stable release (no change): `kotlin(jvm/plugin.spring/plugin.jpa)` `2.4.20`, `org.springframework.boot` `4.1.1` (4.2.0-M1 is a milestone, intentionally skipped), `io.spring.dependency-management` `1.1.7`, `com.google.protobuf` Gradle plugin `0.10.0`, `com.diffplug.spotless` `8.10.2`, `io.gitlab.arturbosch.detekt` `1.23.8`, `io.grpc:*` (`grpcVersion`) `1.84.0`, `io.grpc:grpc-kotlin-stub`/`protoc-gen-grpc-kotlin` `1.5.0`, `org.springframework.modulith:*` `2.1.1` (2.2.0-M1 is a milestone, intentionally skipped), `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `org.postgresql:postgresql` `42.7.13`, `org.springdoc:springdoc-openapi-starter-webmvc-ui` `3.1.1`, `io.mockk:mockk` `1.14.11`, `com.ninja-squad:springmockk` `5.0.1`, ktlint `1.8.0`, `org.jetbrains.kotlinx:kotlinx-coroutines-*` `1.11.0`, `io.jsonwebtoken:jjwt-*` `0.13.0`.

## 2026-09-15

Re-audited every explicit version in `build.gradle.kts` against Maven Central `maven-metadata.xml` (`<release>` field) and the Gradle Plugin Portal, per the user's request to check and update, majors explicitly in scope. No majors were actually available for any backend dependency — every bump below is a minor/patch release.

### kotlin(jvm/plugin.spring/plugin.jpa) `2.4.0 → 2.4.20`
- Confirmed via the Gradle Plugin Portal `org.jetbrains.kotlin.jvm` marker `<release>` metadata

### org.springframework.boot `4.1.0 → 4.1.1`
- The plugin's `<release>` tag reports `4.2.0-M1`, a milestone — intentionally skipped. `4.1.1` is the latest true stable release on the 4.1.x line

### com.diffplug.spotless (Gradle plugin) `8.9.0 → 8.10.2`
- Confirmed via Gradle Plugin Portal metadata

### io.grpc (`grpcVersion`) `1.83.1 → 1.84.0`
- Confirmed via `io/grpc/grpc-core/maven-metadata.xml` `<release>`, cross-checked in lockstep with `grpc-api`, `grpc-netty-shaded`, `grpc-protobuf`, `grpc-stub`, `protoc-gen-grpc-java` — all publish `1.84.0`

### com.google.protobuf:protobuf-java/protobuf-kotlin/protoc (`protobufVersion`) `4.35.1 → 4.36.1`
- `protobuf-java`/`protobuf-kotlin` cleanly report `<release>4.36.1</release>`. `protoc`'s own metadata has a corrupted `<release>` tag (`21.0-rc-1`, an old out-of-scheme leftover) — cross-verified against the lockstep siblings instead, since `protoc` always ships in lockstep with `protobuf-java`

### org.springframework.modulith:* (bom, starter-core, actuator, starter-test) `2.1.0 → 2.1.1`
- The family's `<release>` tag reports `2.2.0-M1`, a milestone — intentionally skipped. `2.1.1` is the latest true stable release on the 2.1.x line. Lockstep family, bumped together

### org.springdoc:springdoc-openapi-starter-webmvc-ui `3.1.0 → 3.1.1`
- Routine patch bump per Maven Central `<release>` metadata

Verified with `./gradlew compileKotlin compileTestKotlin`, `./gradlew test`, `./gradlew detekt`, and `./gradlew spotlessCheck` — all pass with no source changes.

Everything else confirmed already at the latest stable release (no change): `io.spring.dependency-management` `1.1.7`, `com.google.protobuf` Gradle plugin `0.10.0`, `io.gitlab.arturbosch.detekt` `1.23.8` (no stable Kotlin-2.x-native detekt exists yet — only a prerelease `2.0.0-alpha.6` — the Kotlin-2.0.21 classpath pin for detekt's own runtime remains necessary), `io.grpc:grpc-kotlin-stub`/`protoc-gen-grpc-kotlin` `1.5.0` (Maven Central's `<release>` again reports a stray non-semver git-hash publish, not a real release), `io.jsonwebtoken:jjwt-*` `0.13.0`, `kotlinx-coroutines-*` `1.11.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `org.postgresql:postgresql` `42.7.13`, `org.testcontainers:*` `2.0.5`, `io.mockk:mockk` `1.14.11`, `com.ninja-squad:springmockk` `5.0.1`, ktlint (`com.pinterest.ktlint:ktlint-cli`) `1.8.0`.

## 2026-08-06

Re-audited every explicit version in `build.gradle.kts` and the Gradle wrapper against Maven Central `maven-metadata.xml` (`<release>` field) and the Gradle Plugin Portal, per the user's request to check and update.

### Gradle wrapper `9.6.1 → 9.7.0`
- Applied via `./gradlew wrapper --gradle-version 9.7.0` (also updated `perf/gradle/wrapper/gradle-wrapper.properties` to match, in the same pass)

### org.springdoc:springdoc-openapi-starter-webmvc-ui `3.0.3 → 3.1.0`
- Routine minor bump per Maven Central `<release>` metadata; no changelog specifics verified

Verified with `./gradlew compileKotlin compileTestKotlin`, `./gradlew test`, `./gradlew detekt`, and `./gradlew spotlessCheck` — all pass with no code changes.

Everything else confirmed already at the latest stable release (no change): Kotlin `2.4.0` (`2.4.20-Beta2` is pre-release only), Spring Boot `4.1.0`, `io.grpc` `1.83.1`, `com.google.protobuf` Gradle plugin `0.10.0`, `com.diffplug.spotless` Gradle plugin `8.9.0`, detekt `1.23.8`, `com.google.protobuf:protobuf-java`/`protobuf-kotlin` `4.35.1` (`4.36.0-RC2` is a release candidate, intentionally skipped), `grpc-kotlin-stub` `1.5.0` (Maven Central's `<release>` again reports a stray non-semver git-hash publish, not a real release), `jjwt` `0.13.0`, `kotlinx-coroutines` `1.11.0`, `spring-modulith-bom` `2.1.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `io.spring.dependency-management` `1.1.7`, `testcontainers` `2.0.5`, `mockk` `1.14.11`, `springmockk` `5.0.1`, `org.postgresql:postgresql` `42.7.13`, ktlint (`com.pinterest.ktlint:ktlint-cli`) `1.8.0`.

## 2026-07-30

Re-audited every explicit version in `build.gradle.kts` and the Gradle wrapper against Maven Central `maven-metadata.xml` (`<release>` field) and the Gradle Plugin Portal, per the user's request to check and update, majors in scope too. Only two patch/minor bumps were available.

### io.grpc (`grpcVersion`) `1.82.2 → 1.83.1`
- Confirmed via `io/grpc/grpc-core/maven-metadata.xml` `<release>` (and cross-checked `grpc-stub`, `grpc-protobuf`, `grpc-netty-shaded`, `protoc-gen-grpc-java` — all publish in lockstep at `1.83.1`)

### com.diffplug.spotless (Gradle plugin) `8.8.0 → 8.9.0`
- Routine minor bump per Gradle Plugin Portal metadata; no changelog specifics verified

Verified with `./gradlew compileKotlin compileTestKotlin`, `./gradlew test`, `./gradlew detekt`, and `./gradlew spotlessCheck` — all pass with no code changes.

Everything else confirmed already at the latest stable release (no change): Gradle wrapper `9.6.1`, Kotlin `2.4.0` (`2.4.20-Beta2` is pre-release only), Spring Boot `4.1.0`, `com.google.protobuf` Gradle plugin `0.10.0`, detekt `1.23.8`, `com.google.protobuf:protobuf-java`/`protobuf-kotlin` `4.35.1` (`4.36.0-RC1` is a release candidate, intentionally skipped), `grpc-kotlin-stub` `1.5.0` (Maven Central's `<release>` again reports a stray non-semver git-hash publish, not a real release — see the 2026-07-07 note below), `jjwt` `0.13.0`, `kotlinx-coroutines` `1.11.0`, `spring-modulith-bom` `2.1.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `springdoc-openapi-starter-webmvc-ui` `3.0.3`, `io.spring.dependency-management` `1.1.7`, `testcontainers` `2.0.5`, `mockk` `1.14.11`, `springmockk` `5.0.1`, `org.postgresql:postgresql` `42.7.13`, ktlint (`com.pinterest.ktlint:ktlint-cli`) `1.8.0`.

## 2026-07-10

Re-audited every explicit version in `build.gradle.kts` against Maven Central `maven-metadata.xml` (`<release>` field, not the lagging `search.maven.org` Solr index — cross-checked and confirmed the Solr index under-reports several packages already at their true latest, e.g. `springdoc-openapi-starter-webmvc-ui`, `mockk`, `springmockk`, `spotless-plugin-gradle`, `kotlinx-coroutines-core`, `protobuf-java`, which the XML metadata confirmed were already current). Per explicit user request, majors were in scope too — none were available/compatible.

### io.grpc (`grpcVersion`) `1.82.1 → 1.82.2`
- Routine patch bump (`grpc-core` `<release>` on Maven Central)

Verified with `./gradlew compileKotlin compileTestKotlin` and `./gradlew test` — both pass with no code changes.

Everything else confirmed already at the latest stable release (no change): Gradle wrapper `9.6.1`, Kotlin `2.4.0` (newer `2.4.20-Beta1` is pre-release only), Spring Boot `4.1.0`, `com.google.protobuf` Gradle plugin `0.10.0`, `com.diffplug.spotless` Gradle plugin `8.8.0`, detekt `1.23.8`, `com.google.protobuf:protobuf-java`/`protobuf-kotlin` `4.35.1` (newer `4.36.0-RC1` is a release candidate, intentionally skipped), `grpc-kotlin-stub` `1.5.0`, `jjwt` `0.13.0`, `kotlinx-coroutines` `1.11.0`, `spring-modulith-bom` `2.1.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `springdoc-openapi-starter-webmvc-ui` `3.0.3`, `testcontainers` `2.0.5`, `mockk` `1.14.11`, `springmockk` `5.0.1`, `org.postgresql:postgresql` `42.7.13`, ktlint `1.8.0`.

## 2026-07-07

Re-audited every explicit version in `build.gradle.kts` and the Gradle wrapper against Maven Central / Gradle Plugin Portal `maven-metadata.xml`, per the user's request to check and update, including majors. Almost everything was already at the latest stable release (four days after the previous audit); only one patch bump was available:

### org.postgresql:postgresql `42.7.12 → 42.7.13`
- Released 2026-07-06. Notable changes from the pgjdbc changelog:
  - `reWriteBatchedInserts` now merges up to 32768 rows into one multi-values `INSERT` (bounded by the 65535 bind-parameter limit), instead of capping at 128; new `reWriteBatchedInsertsSize` property lowers the cap if needed
  - Prepared-statement cache is now invalidated after CREATE/DROP/ALTER (new `flushCacheOnDdl` property, default `true`) and after a `search_path` change reported via GUC_REPORT (PostgreSQL 18+)
  - `PGXAConnection` no longer saves/restores the underlying connection's `autoCommit` flag around XA-protocol SQL, fixing "2nd phase commit must be issued using an idle connection" failures during recovery on managed datasources (TomEE, WildFly, WebSphere Liberty)
  - `PGXAConnection.prepare()` now mutates XA state only after `PREPARE TRANSACTION` succeeds, fixing a `rollback(xid)` mishandling case that Narayana escalated to `HeuristicMixedException`
  - Empty `timestamp`/`timestamptz`/`date` text now raises a clear `SQLException` (`22007`) instead of an `ArrayIndexOutOfBoundsException`
  - Various other fixes: `LargeObject.close()` now flushes buffered writes before closing; `classLoaderStrategy` connection property added for non-flat classpaths (Quarkus, OSGi); FIPS JVM support for building PKIX trust anchors without a `KeyStore`

No compilation or test changes were required — `./gradlew build -x test`, `./gradlew test`, `./gradlew detekt spotlessCheck` all pass unchanged.

Everything else was verified as already at the latest stable release and left unchanged: Gradle wrapper `9.6.1` (confirmed current via `services.gradle.org/versions/current`), Kotlin `2.4.0` (the only newer entries on the Gradle Plugin Portal are pre-release: `2.4.0-RC2`, `2.4.10-RC`, `2.4.20-Beta1`), Spring Boot `4.1.0`, `io.spring.dependency-management` `1.1.7`, `com.google.protobuf` Gradle plugin `0.10.0`, `com.diffplug.spotless` Gradle plugin `8.8.0`, detekt `1.23.8`, `io.grpc` `1.82.1`, `com.google.protobuf:protobuf-java`/`protobuf-kotlin` `4.35.1`, `jjwt` `0.13.0`, `kotlinx-coroutines` `1.11.0`, `spring-modulith-bom` `2.1.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `springdoc-openapi-starter-webmvc-ui` `3.0.3`, `testcontainers` `2.0.5`, `mockk` `1.14.11`, `springmockk` `5.0.1`, ktlint `1.8.0`.

Note on `grpc-kotlin-stub`: Maven Central's `maven-metadata.xml` `<latest>`/`<release>` fields report a raw git-commit-hash "version" (`6f774052d1d6923f8af2e0023886d69949b695ee`) published after `1.5.0`. That is not a semver release (no corresponding GitHub release/tag was found) and was treated as a stray/dev publish rather than a real stable version — `grpc-kotlin-stub` was left at `1.5.0`, the newest proper release.

## 2026-07-03

Full audit of every explicit version in `build.gradle.kts` and the Gradle wrapper against Maven Central / Gradle Plugin Portal `maven-metadata.xml` (source of truth, not `search.maven.org`, which lags). Most dependencies were already at the latest stable release; the following had newer stable versions available:

### Gradle wrapper `9.4.1 → 9.6.1`
- Routine version bump (latest stable per `https://services.gradle.org/versions/current`)

### com.diffplug.spotless (Gradle plugin) `8.6.0 → 8.8.0`
- Routine version bump (two patch/minor releases since 8.6.0; no changelog specifics verified)

### io.grpc (`grpcVersion`) `1.82.0 → 1.82.1`
- Routine patch bump

### com.google.protobuf (`protobufVersion`, protobuf-java/protobuf-kotlin/protoc) `4.35.0 → 4.35.1`
- Routine patch bump

### org.postgresql:postgresql `42.7.11 → 42.7.12`
- Routine patch bump

No compilation or test changes were required — `./gradlew build -x test`, `./gradlew test`, `./gradlew detekt spotlessCheck` all pass unchanged.

Everything else declared in `build.gradle.kts` was already at the latest stable release as of this audit and was left unchanged: Kotlin `2.4.0`, Spring Boot `4.1.0`, `io.spring.dependency-management` `1.1.7`, `com.google.protobuf` Gradle plugin `0.10.0`, detekt `1.23.8`, `grpc-kotlin-stub` `1.5.0`, `jjwt` `0.13.0`, `kotlinx-coroutines` `1.11.0`, `spring-modulith-bom` `2.1.0`, `net.devh:grpc-server-spring-boot-starter` `3.1.0.RELEASE`, `springdoc-openapi-starter-webmvc-ui` `3.0.3`, `testcontainers` `2.0.5`, `mockk` `1.14.11`, `springmockk` `5.0.1`, ktlint `1.8.0`.

Note: `backend/gradle.properties` (untracked, machine-local `org.gradle.java.home` pointing at a personal JDK install) and `backend/detekt-baseline.xml` (untracked detekt baseline) were left untouched as instructed — they were absent from this worktree checkout and were copied over from the main working tree only so the build/detekt/test commands above could run; their content was not modified.

## 2026-06-11

### Kotlin `2.3.21 → 2.4.0`
- Стабилизированы context parameters, explicit backing fields и annotation use-site targets
- Экспериментальная поддержка collection literals (`[1, 2, 3]` вместо `listOf(...)`)
- Стабилизирован UUID API в стандартной библиотеке; добавлены функции проверки порядка коллекций
- Kotlin/JVM: поддержка Java 26 и включена по умолчанию запись аннотаций в метаданные классов

### org.springframework.boot `4.0.6 → 4.1.0`
- Добавлена нативная auto-configuration для gRPC серверов и клиентов (актуально, хотя проект использует `net.devh` стартер)
- Клиенты HTTP (`RestClient`, `WebClient`) получили `InetAddressFilter` для защиты от SSRF-атак
- Автоматическая регистрация `RedisMessageListenerContainer` при наличии listener-методов
- Обновлена базовая платформа: Spring Framework 7.1, Micrometer 1.16

### io.grpc:grpc-java `1.81.0 → 1.82.0`
- Исправлен jitter диапазона backoff ретраев до `[0.8, 1.2]` (соответствие gRPC A6)
- Исправлено состояние гонки в `RetriableStream` — счётчик `inFlightSubStreams` мог стать рассогласованным при конкурентных retry/deadline, вызывая зависание вызовов

### org.springframework.modulith:spring-modulith-bom `2.0.1 → 2.1.0`
- `@ModuleSlicing` теперь предпочитает явно объявленные классы с `@SpringBootApplication`
- Улучшена обработка транзакций в интеграции с JobRunr
- Обновлена платформа: Spring Boot 4.1.0, Spring Framework 7.1

### io.mockk:mockk `1.14.9 → 1.14.11`
- `1.14.10`: Исправления совместимости с Kotlin 2.4.0
- `1.14.11`: Параметр `clear = true` в `confirmVerified()` — сбрасывает флаги верификации и записанные вызовы после подтверждения

### com.diffplug.spotless (Gradle plugin) `8.5.0 → 8.6.0`
- Исправлена `predeclareDepsFromBuildscript()` для Gradle 9.x (устранена оставшаяся несовместимость)
- Обновлены встроенные версии инструментов форматирования по умолчанию

## 2026-05-27

### Включены виртуальные потоки Java 21 (Project Loom)
- Добавлено `spring.threads.virtual.enabled: true` в `application.yml`
- Tomcat переключён на `VirtualThreadExecutor` для обработки HTTP-запросов
- `@Async`-задачи (отправка email в `NotificationAdapter`) теперь исполняются на виртуальных потоках
- `Thread.sleep()` в `withRetry()` паркует виртуальный поток вместо блокировки платформенного

## 2026-05-25

### com.google.protobuf:protobuf-kotlin `4.34.1 → 4.35.0`
- Добавлен `enforce_naming_style` enum feature (Edition 2026) — обнаруживает и предотвращает коллизии имён полей в схемах
- Генератор Kotlin/Native теперь использует полностью квалифицированные scalar-типы
- Исправлен JSON-форматтер: убран `toBigIntegerExact()`, вызывавший деградацию производительности при больших экспонентах
- Добавлены вспомогательные функции `BytecodeClassName` в генераторе Java-кода
- Поддержка Bazel 9; поддержка Bazel 7 прекращена (актуально только при сборке protobuf из исходников)

### org.springframework.modulith:spring-modulith-bom `2.0.0 → 2.0.1`
- Исправлена регрессия в `@ApplicationModuleTest` — бины из тестовых конфигураций не поднимались при bootstrap
- Исправлена генерация CGLib-прокси для `JdbcEventPublicationRepositoryV2`, ломавшая компиляцию GraalVM native image
- Исправлен `ClassNotFoundException` при обработке классов `package-info` во время bootstrap
- Добавлена возможность сброса сдвига в `TimeMachine` для более гибкого тестирования времени
- Обновлены транзитивные зависимости: Spring Boot 4.0.1, Spring Framework 7.0.2, jMolecules 2025.0.2, Testcontainers 2.0.3, Micrometer Tracing 1.6.1

### com.diffplug.spotless (Gradle plugin) `8.4.0 → 8.5.0`
- Добавлен формат `toml` с шагом `versionCatalog()` для форматирования и сортировки файлов `libs.versions.toml`
- Scalafmt: версия теперь автоматически читается из конфиг-файла, если не задана явно в плагине
- Исправлена `predeclareDepsFromBuildscript()` — была сломана под Gradle 9
- Исправлена неидемпотентность форматирования при совместном использовании `importOrder()` и `greclipse()`
- Обновлены встроенные версии по умолчанию: Cleanthat `2.24 → 2.25`, Eclipse JDT `4.35 → 4.39`
- Расширение `spotlessPredeclare` теперь видно через type-safe accessors Kotlin DSL без предварительного включения
