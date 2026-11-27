# Dependency Updates

## 2026-11-28

Stable dependency refresh; per user request, majors included. Versions checked against the upstream registry on 2026-11-27/28.

### @tanstack/react-query `5.106.1 → 5.108.4`

- npm `dist-tags.latest`: `5.108.4`. Included releases: `5.107.0`, `5.107.1`, `5.107.2`, `5.108.0`, `5.108.1`, `5.108.2`, `5.108.3`, `5.108.4`.
- Upstream release history: https://tanstack.com/query. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### @tanstack/react-query-devtools `5.106.1 → 5.108.4`

- npm `dist-tags.latest`: `5.108.4`. Included releases: `5.107.0`, `5.107.1`, `5.107.2`, `5.108.0`, `5.108.1`, `5.108.2`, `5.108.3`, `5.108.4`.
- Upstream release history: https://tanstack.com/query. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### axios `1.21.0 → 1.21.1`

- npm `dist-tags.latest`: `1.21.1`. Included releases: `1.21.1`.
- Upstream release history: https://axios-http.com. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### lucide-react `1.70.0 → 1.82.0`

- npm `dist-tags.latest`: `1.82.0`. Included releases: `1.71.0`, `1.72.0`, `1.73.0`, `1.74.0`, `1.75.0`, `1.76.0`, `1.77.0`, `1.78.0`, `1.79.0`, `1.80.0`, `1.81.0`, `1.82.0`.
- Upstream release history: https://lucide.dev. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### react-router `8.5.1 → 8.5.3`

- npm `dist-tags.latest`: `8.5.3`. Included releases: `8.5.2`, `8.5.3`.
- Upstream release history: https://www.npmjs.com/package/react-router. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### tailwind-merge `3.7.0 → 3.7.1`

- npm `dist-tags.latest`: `3.7.1`. Included releases: `3.7.1`.
- Upstream release history: https://github.com/dcastil/tailwind-merge. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### @testing-library/jest-dom `7.0.1 → 8.0.0`

- npm `dist-tags.latest`: `8.0.0`. Included releases: `8.0.0`.
- Upstream release history: https://github.com/testing-library/jest-dom#readme. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.
- Major 8 works with the existing Vitest setup and all 173 assertions/tests; no matcher or setup adaptation was necessary.

### @testing-library/user-event `14.6.8 → 14.6.13`

- npm `dist-tags.latest`: `14.6.13`. Included releases: `14.6.9`, `14.6.10`, `14.6.11`, `14.6.12`, `14.6.13`.
- Upstream release history: https://github.com/testing-library/user-event#readme. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### @types/node `26.6.6 → 26.6.11`

- npm `dist-tags.latest`: `26.6.11`. Included releases: `26.6.7`, `26.6.8`, `26.6.9`, `26.6.10`, `26.6.11`.
- Upstream release history: https://github.com/DefinitelyTyped/DefinitelyTyped/tree/master/types/node. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### @types/react `19.3.0 → 19.3.3`

- npm `dist-tags.latest`: `19.3.3`. Included releases: `19.3.1`, `19.3.2`, `19.3.3`.
- Upstream release history: https://github.com/DefinitelyTyped/DefinitelyTyped/tree/master/types/react. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### @vitejs/plugin-react `6.2.1 → 6.3.0`

- npm `dist-tags.latest`: `6.3.0`. Included releases: `6.3.0`.
- Upstream release history: https://github.com/vitejs/vite-plugin-react/tree/main/packages/plugin-react#readme. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### eslint `10.14.0 → 10.16.0`

- npm `dist-tags.latest`: `10.16.0`. Included releases: `10.15.0`, `10.16.0`.
- Upstream release history: https://eslint.org. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### jsdom `31.0.0 → 31.0.1`

- npm `dist-tags.latest`: `31.0.1`. Included releases: `31.0.1`.
- Upstream release history: https://github.com/jsdom/jsdom#readme. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### typescript-eslint `8.72.1 → 8.74.0`

- npm `dist-tags.latest`: `8.74.0`. Included releases: `8.72.2`, `8.73.0`, `8.74.0`.
- Upstream release history: https://typescript-eslint.io/packages/typescript-eslint. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### vite `8.3.6 → 8.4.0`

- npm `dist-tags.latest`: `8.4.0`. Included releases: `8.3.7`, `8.3.8`, `8.4.0`.
- Upstream release history: https://vite.dev. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

### vitest `5.1.0 → 5.1.2`

- npm `dist-tags.latest`: `5.1.2`. Included releases: `5.1.1`, `5.1.2`.
- Upstream release history: https://vitest.dev. Release-by-release behavioral notes have not been fully reviewed; compatibility is covered by the checks below.

Validation: `npm install`, lint, 29 test files / 173 tests, SPA build, Keycloak theme build and `check:api` passed. Existing jsdom navigation and Keycloak translation warnings remain. Other direct dependencies remain unchanged; npm reported zero vulnerabilities.

## 2026-11-06 — stage 2: jsdom major migration

### jsdom `30.1.3 → 31.0.0`

- Per user request, majors included. Confirmed npm dist-tags.latest is 31.0.0; no intermediate stable releases were published between 30.1.3 and 31.0.0. Sources: [npm metadata](https://registry.npmjs.org/jsdom/31.0.0), [official release notes](https://github.com/jsdom/jsdom/releases/tag/v31.0.0).
- Breaking changes: replaces CSS parsing, selector matching and computed styles with an integrated implementation; CSS serialization and computed values may differ. HTML/XML parsing can pause at blocking scripts and return partially parsed documents; consumers requiring a finished document must observe readiness/load events. The optional canvas backend changes from canvas to @napi-rs/canvas v1.0.13+ (v1.x).
- Other changes include fixes to document.write/open/close, script ordering, resource cancellation, focus transitions and pending-request memory leaks, plus window.reportError and additional ARIA properties.
- Required Node range is `^22.22.2 || ^24.15.0 || >=26.0.0`; verified on Node 26.13.0. Local development and frontend CI already select Node 26 through .nvmrc. Vitest 5.1.0 accepts the new jsdom version and resolves the same deduplicated instance.
- Refreshed package-lock.json for jsdom and its dependencies. No canvas backend is installed or needed by the current tests. No application, test, mock or Vitest configuration changes were required.
- Passed: npm install, npm ls jsdom, npm run lint, npm test (29 files / 173 tests), npm run build (TypeScript + Vite production build), git diff --check. The same seven unsupported document-navigation messages seen with jsdom 30 remain; the test process exits successfully. Browser/e2e tests were not run: this stage changes the Vitest DOM environment.
- Other direct dependencies remain at the versions validated in stage 1. Broader dependency audit results remain in the preceding stage's record; only jsdom was rechecked and updated in this stage. Pre-releases are excluded. No existing documentation version table named jsdom, so no version replacement was needed there.

## 2026-11-06 — stage 1: frontend patch/minor updates

Stage 1 of the dependency update plan. Majors are in scope for the overall plan, per user request; jsdom 31 is reserved for stage 2. Stable npm dist-tags and every intermediate version were checked against the npm registry on 2026-11-06. No application source changes were required.

### @tanstack/react-query `5.105.2 → 5.106.1`

- [5.105.3](https://github.com/TanStack/query/releases/tag/%40tanstack/query-core%405.105.3): fixes a cancelled retry pausing a query and permits static queries without data to refetch after reset/invalidation.
- [5.106.0](https://github.com/TanStack/query/releases/tag/%40tanstack/react-query%405.106.0): aligns query-core; upstream reports no query-core changes in this release.
- [5.106.1](https://github.com/TanStack/query/releases/tag/%40tanstack/react-query%405.106.1): aligns query-core again. React 19 remains supported.

### @tanstack/react-query-devtools `5.105.2 → 5.106.1`

- [5.105.3](https://github.com/TanStack/query/releases/tag/%40tanstack/react-query-devtools%405.105.3): aligns query-devtools and React Query.
- [5.106.0](https://github.com/TanStack/query/releases/tag/%40tanstack/react-query-devtools%405.106.0): inline panels fill the container height, retaining a 500px default when no height is set.
- [5.106.1](https://github.com/TanStack/query/releases/tag/%40tanstack/react-query-devtools%405.106.1): keeps devtools left-to-right regardless of page direction or browser language.

### lucide-react `1.66.0 → 1.70.0`

- [1.67.0](https://github.com/lucide-icons/lucide/releases/tag/1.67.0): adds globe/flow icons and adjusts chef-hat and letter-j drawings.
- [1.68.0](https://github.com/lucide-icons/lucide/releases/tag/1.68.0): adds mango and renames warning/alert icons to exclamation-point names upstream; existing application imports still compile.
- [1.69.0](https://github.com/lucide-icons/lucide/releases/tag/1.69.0): adds package-pen, package-question-mark, opacity and circle-fading-check.
- [1.70.0](https://github.com/lucide-icons/lucide/releases/tag/1.70.0): adds search, moped, user-exclamation-point and grid icons; includes a React Native alias runtime fix.

### zustand `5.0.16 → 5.1.0`

- [5.1.0](https://github.com/pmndrs/zustand/releases/tag/v5.1.0): persist accepts PromiseLike storage/migration results and rehydrate returns a native Promise; devtools gains actionCreators dispatch support. Existing auth/theme store tests pass.

### tailwindcss `4.3.3 → 4.3.5`

- [4.3.4](https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.4): fixes source watching, scope handling, utility parsing and CSS output; adds the upstream Turbopack loader (not used here).
- [4.3.5](https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5): fixes color-mix fallbacks, WASM scanner loading/rescans and node type declarations; improves canonicalization performance.

### @tailwindcss/vite `4.3.3 → 4.3.5`

- [4.3.4](https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.4): fixes bundledDev edit crashes and unwanted full reloads for scanned non-module files; aligns compiler/scanner packages.
- [4.3.5](https://github.com/tailwindlabs/tailwindcss/releases/tag/v4.3.5): aligns with the compiler/scanner fixes above. Vite 8 remains within the supported peer range.

### vite `8.3.5 → 8.3.6`

- [8.3.6](https://github.com/vitejs/vite/releases/tag/v8.3.6): fixes dependency optimizer resolution/cache detection, HTML attribute escaping, WASM filesystem access checks and worker chunk retention, among other bundler fixes. Production and Keycloak theme builds pass on Node 26.13.0.

### minimatch (override) `11.0.4 → 11.0.5`

- [11.0.5 metadata](https://registry.npmjs.org/minimatch/11.0.5): refreshes the existing global override. No GitHub release notes are published at the v11.0.5 release endpoint; no unverified behavior changes are claimed. ESLint passes with the updated matcher.

### Lockfile, unchanged dependencies and validation

- Refreshed package-lock.json with npm 11.20.0. It includes the selected packages' transitive updates (query-core/devtools, Tailwind node/oxide, Lightning CSS, Rolldown) and npm dependency deduplication. No other direct dependency versions changed.
- Other direct frontend dependencies remain at the versions verified in the audit: axios, class-variance-authority, clsx, date-fns, keycloakify, oidc-client-ts, radix-ui, React/React DOM, react-router, tailwind-merge, Testing Library packages, Node/React types, TypeScript aliases, plugin-react, ESLint/react-hooks, openapi-typescript, typescript-eslint and Vitest. jsdom remains at 30.1.3 intentionally for the separate major migration. Pre-releases were excluded.
- Passed: npm install, npm ls --depth=0, npm run lint, npm test (29 files / 173 tests), npm run build (via build-keycloak-theme), and npm run build-keycloak-theme (Temurin 21.0.11 for the theme build).
- Validation output includes jsdom's unsupported document-navigation messages and Keycloakify's warning about statically evaluating withCustomTranslations; both commands exit successfully. Browser/e2e tests were not run in this stage.

## 2026-11-02 — all dependencies, majors in scope

Latest stable releases checked against the upstream registries on 2026-11-02; per user request, majors included. No minimum release-age restriction in this pass. Pre-releases are excluded; npm dist-tags.latest selects stable package releases. Each release-history link below identifies the changes for that intermediate version.

### @tanstack/react-query `5.104.1 → 5.105.2`

- Server-state cache and React hooks; kept aligned with devtools.
- Intermediate release metadata/source references: [5.104.2](https://registry.npmjs.org/@tanstack%2freact-query/5.104.2) → [5.104.3](https://registry.npmjs.org/@tanstack%2freact-query/5.104.3) → [5.104.4](https://registry.npmjs.org/@tanstack%2freact-query/5.104.4) → [5.104.5](https://registry.npmjs.org/@tanstack%2freact-query/5.104.5) → [5.105.0](https://registry.npmjs.org/@tanstack%2freact-query/5.105.0) → [5.105.1](https://registry.npmjs.org/@tanstack%2freact-query/5.105.1) → [5.105.2](https://registry.npmjs.org/@tanstack%2freact-query/5.105.2).

### @tanstack/react-query-devtools `5.104.1 → 5.105.2`

- Development query inspector; kept aligned with React Query.
- Intermediate release metadata/source references: [5.104.2](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.104.2) → [5.104.3](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.104.3) → [5.104.4](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.104.4) → [5.104.5](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.104.5) → [5.105.0](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.105.0) → [5.105.1](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.105.1) → [5.105.2](https://registry.npmjs.org/@tanstack%2freact-query-devtools/5.105.2).

### axios `1.20.0 → 1.21.0`

- HTTP transport; the refreshed lockfile also includes the fixed follow-redirects release.
- Intermediate release metadata/source references: [1.21.0](https://registry.npmjs.org/axios/1.21.0).

### keycloakify `11.16.1 → 11.16.4`

- Login/email theme builder; the theme JAR builds successfully.
- Intermediate release metadata/source references: [11.16.2](https://registry.npmjs.org/keycloakify/11.16.2) → [11.16.3](https://registry.npmjs.org/keycloakify/11.16.3) → [11.16.4](https://registry.npmjs.org/keycloakify/11.16.4).

### lucide-react `1.52.0 → 1.66.0`

- Icon components; application imports compile against the updated icon catalogue.
- Intermediate release metadata/source references: [1.53.0](https://registry.npmjs.org/lucide-react/1.53.0) → [1.54.0](https://registry.npmjs.org/lucide-react/1.54.0) → [1.55.0](https://registry.npmjs.org/lucide-react/1.55.0) → [1.56.0](https://registry.npmjs.org/lucide-react/1.56.0) → [1.57.0](https://registry.npmjs.org/lucide-react/1.57.0) → [1.58.0](https://registry.npmjs.org/lucide-react/1.58.0) → [1.59.0](https://registry.npmjs.org/lucide-react/1.59.0) → [1.60.0](https://registry.npmjs.org/lucide-react/1.60.0) → [1.61.0](https://registry.npmjs.org/lucide-react/1.61.0) → [1.62.0](https://registry.npmjs.org/lucide-react/1.62.0) → [1.63.0](https://registry.npmjs.org/lucide-react/1.63.0) → [1.64.0](https://registry.npmjs.org/lucide-react/1.64.0) → [1.65.0](https://registry.npmjs.org/lucide-react/1.65.0) → [1.66.0](https://registry.npmjs.org/lucide-react/1.66.0).

### radix-ui `1.7.0 → 1.8.1`

- Accessible UI primitives; component tests and TypeScript build pass.
- Intermediate release metadata/source references: [1.8.0](https://registry.npmjs.org/radix-ui/1.8.0) → [1.8.1](https://registry.npmjs.org/radix-ui/1.8.1).

### react `19.3.0 → 19.3.1`

- React runtime; react-dom updated together.
- Intermediate release metadata/source references: [19.3.1](https://registry.npmjs.org/react/19.3.1).

### react-dom `19.3.0 → 19.3.1`

- DOM renderer; React runtime updated together.
- Intermediate release metadata/source references: [19.3.1](https://registry.npmjs.org/react-dom/19.3.1).

### react-router `8.4.0 → 8.5.1`

- Declarative routing; route and session tests pass.
- Intermediate release metadata/source references: [8.5.0](https://registry.npmjs.org/react-router/8.5.0) → [8.5.1](https://registry.npmjs.org/react-router/8.5.1).

### zustand `5.0.15 → 5.0.16`

- Auth/theme stores; existing store tests pass.
- Intermediate release metadata/source references: [5.0.16](https://registry.npmjs.org/zustand/5.0.16).

### @testing-library/user-event `14.6.7 → 14.6.8`

- Interaction simulation in component tests.
- Intermediate release metadata/source references: [14.6.8](https://registry.npmjs.org/@testing-library%2fuser-event/14.6.8).

### @types/node `26.6.4 → 26.6.6`

- Node 26 declarations; compiler and configuration imports still type-check.
- Intermediate release metadata/source references: [26.6.5](https://registry.npmjs.org/@types%2fnode/26.6.5) → [26.6.6](https://registry.npmjs.org/@types%2fnode/26.6.6).

### @vitejs/plugin-react `6.1.2 → 6.2.1`

- Vite React transform/plugin; production build passes.
- Intermediate release metadata/source references: [6.2.0](https://registry.npmjs.org/@vitejs%2fplugin-react/6.2.0) → [6.2.1](https://registry.npmjs.org/@vitejs%2fplugin-react/6.2.1).

### eslint `10.12.0 → 10.14.0`

- Static analysis; existing configuration works without source changes.
- Intermediate release metadata/source references: [10.13.0](https://registry.npmjs.org/eslint/10.13.0) → [10.14.0](https://registry.npmjs.org/eslint/10.14.0).

### jsdom `30.1.2 → 30.1.3`

- DOM test environment; all component tests pass.
- Intermediate release metadata/source references: [30.1.3](https://registry.npmjs.org/jsdom/30.1.3).

### typescript-eslint `8.71.1 → 8.72.1`

- Type-aware linting; the TypeScript 6 API alias remains necessary.
- Intermediate release metadata/source references: [8.71.2](https://registry.npmjs.org/typescript-eslint/8.71.2) → [8.72.0](https://registry.npmjs.org/typescript-eslint/8.72.0) → [8.72.1](https://registry.npmjs.org/typescript-eslint/8.72.1).

### vite `8.3.3 → 8.3.5`

- SPA bundler; production and theme builds pass.
- Intermediate release metadata/source references: [8.3.4](https://registry.npmjs.org/vite/8.3.4) → [8.3.5](https://registry.npmjs.org/vite/8.3.5).

### vitest `5.0.3 → 5.1.0`

- Test runner; all 173 existing tests pass.
- Intermediate release metadata/source references: [5.0.4](https://registry.npmjs.org/vitest/5.0.4) → [5.0.5](https://registry.npmjs.org/vitest/5.0.5) → [5.1.0](https://registry.npmjs.org/vitest/5.1.0).

### minimatch `5.1.9 / 10.2.6 → 11.0.4` (major override)

- Global override removes the vulnerable versions under ESLint, typescript-eslint and Redocly; all use the public matching API. This is intentionally a major transitive update. [Advisory](https://github.com/advisories/GHSA-g3hv-75wg-m249); [upstream changelog](https://github.com/isaacs/minimatch/blob/main/changelog.md).
- The ESLint scan, all frontend tests and OpenAPI type regeneration pass with the override.

### follow-redirects `1.16.1 → 1.16.2` (lockfile)

- Fixes handling of cross-realm sensitive-header arrays during redirects. [Advisory](https://github.com/advisories/GHSA-mrwp-f3q8-3g9p).

### Checked, left unchanged

- TypeScript native alias `7.0.2` and classic API alias `6.0.2`, Tailwind packages `4.3.3`, oidc-client-ts `3.5.0`, openapi-typescript `7.13.0`, Testing Library React `16.3.3` / jest-dom `7.0.1`, React types `19.3.0`, eslint-plugin-react-hooks `7.1.1`, date-fns `4.4.0`, tailwind-merge `3.7.0`, clsx `2.1.1` and class-variance-authority `0.7.1`: latest stable. Node 26 remains the runtime line; prereleases excluded.

Verified: `npm run lint`, `npm test` (173 tests), `npm run build-keycloak-theme`, `npm run check:api`; install/update audit: 0 vulnerabilities. Keycloakify still prints a static-evaluation warning for the existing imported custom-translation objects; the build succeeds.

## 2026-10-27 — zod (transitive, dev only): `npm audit` fix

`npm audit` reported GHSA-mrhx-c7xc-m3w5 (high: memory exhaustion while validating oversized constrained collections, fixed in `4.6.6`). Production dependencies were clean (`npm audit --omit=dev`: 0). Versions checked with `npm view zod time`; rule kept: stable releases at least two weeks old (on or before 2026-10-13).

### zod `4.4.3 → 4.6.7` (lockfile only)
- Dev-only: `eslint-plugin-react-hooks` 7.1.1 and its `zod-validation-error` 4.0.2 depend on it; nothing in `src/` imports zod. `npm audit fix` moved the lockfile within their `^4` range, `package.json` unchanged
- `4.5.0` (2026-08-28): `z.compile()`, `z.creditCard()`, `z.properties()`, `z.deepPartial()`/`.exactPartial()`, `z.validate()`, ~9x smaller schema memory footprint, new locales. `4.5.1`–`4.5.4` (2026-08-28/29): `vi.spyOn` on prototype method getters, numeric record keys as strings in `toJSONSchema`, the cycle walk no longer fires a default factory; the rest release/docs
- `4.6.0` (2026-09-09): `.validate()` fast path, `z.instanceof().properties()`, `fromJSONSchema()` enforces six more keywords, `z.iban()`, `z.withParser()`, faster CommonJS, memory retention in recursive schemas fixed (a 4.5 OOM), `@zod/mini` as its own package. `4.6.1`: unique tags with defaulted discriminators, deferred recursive object index inference, Tajik locale. `4.6.2`: undefined prefault outputs and object keys preserved. `4.6.3`: `z.properties()` is a check again. `4.6.4`: `z.currencyCode()`, `z.url()` via `URL.canParse()`. `4.6.5`: `.properties()` shape keyed off the instance type, `z.currencyCode()` re-landed
- `4.6.6` (2026-10-11): the GHSA-mrhx-c7xc-m3w5 fix (its release notes list only docs/release-pipeline commits); `4.6.7` (2026-10-12): version bump only
- Verified: `npm run lint` (the only consumer), `npm test`, `npm run build`; `npm audit` → 0 vulnerabilities

## 2026-10-21 — all dependencies, majors in scope

Checked against the npm registry (`npm view <pkg> time`), per the user's request with majors in scope. Only stable releases at least two weeks old (published on or before 2026-10-07) — the lockfile pins exactly those (installed as `pkg@x.y.z`, so `^` ranges don't pull in newer ones).

### react-router `7.18.4 → 8.4.0` (major)
- 8.0 removes `react-router-dom` (already not used here), the `future.v8_*` flags (none set), `hasErrorBoundary` on routes, makes the packages ESM-only and raises the minimum to React `19.2.7` / Node `22.22.0` (we run 19.3 / 26). Nothing in declarative mode (`BrowserRouter`, `Routes`, hooks, `MemoryRouter` in tests) changed. 8.1–8.4: route metadata in instrumentations, granular internal contexts (fewer re-renders), `createStaticRouter({ branches })` deprecated — none used. `8.5.0` is too young

### msw `2.15.0` → removed
- Not imported anywhere (tests mock API modules with `vi.mock`, `dev:mock` uses `mock-plugin.ts`); upgrading it to 3.x would only have added an unused dependency with a postinstall script. Its removal exposed that `@types/node` (needed by `vite.config.ts`/`mock-plugin.ts`) had only arrived transitively through msw → now an explicit devDependency

### @types/node `26.6.4` (new, explicit)
- Matches the Node 26 runtime (`.nvmrc`)

### @tanstack/react-query + react-query-devtools `5.103.2 → 5.104.1`
- 5.103.3: codemods packaging fix; 5.104.0: packages built with Vite 8; 5.104.1: query-core dependency bump only

### vite `8.3.1 → 8.3.3`
- 8.3.2: CSS preload with `renderBuiltUrl` queries, lazy-chunk sourcemaps in bundled dev, percent-encoded `srcset`, `build.rolldownOptions.output.minify` merging, watcher errors no longer crash the server; 8.3.3: `fs.serve` check for `?vite-wasm-instance`, `transformIndexHtml` filename without queries
- Adopted: the config's relative imports now carry their `.ts` extension (`./mock-plugin.ts`, `./src/login/messages_ru.ts`, `./src/api/generated/schema.ts`), which Vite asks for ahead of `configLoader: 'native'` becoming the default. The native loader itself can't be used yet: `keycloakify/vite-plugin` is published as a directory import, which Node's ESM resolver rejects

### vitest `5.0.2 → 5.0.3`, @vitejs/plugin-react `6.1.1 → 6.1.2`
- vitest: `repeats` result isolation, no retry of expectedly failing `test.fails`, project-scoped cache keys; plugin-react: HMR for compound components, `compiler.logDiagnostics`, no fast refresh for non-JSX files with the compiler on

### eslint `10.11.0 → 10.12.0`, typescript-eslint `8.70.1 → 8.71.1`
- eslint: astral letters in `new-cap` and others, several false-positive fixes; typescript-eslint 8.71.0 adds `no-unsafe-enum-assignment` (not enabled — the codebase has no enums), 8.71.1 rule fixes. Lint output unchanged

### radix-ui `1.6.7 → 1.7.0`, lucide-react `1.48.0 → 1.52.0`, jsdom `30.1.1 → 30.1.2`
- radix-ui minor; lucide: new icons, `@types/react` as optional peer, escaped attribute values in `buildLucideSvg` (1.50); jsdom patch

### Transitive security fixes (`npm audit fix`)
- `follow-redirects` `1.16.0 → 1.16.1` (via axios; two high advisories about credential headers on cross-origin redirects — GHSA-q3jh-wrc6-jgq8, GHSA-8r9p-f939-6h3c) and `brace-expansion` (DoS, GHSA-6j4f-fj2g-mc7p); `npm audit` now reports 0 vulnerabilities

### Docker image `nginx:1.27.4-alpine → 1.31.6-alpine`
- Same tag as the gateway (see `infra/DEPENDENCY_UPDATES.md`)

Checked and left unchanged (already latest or newer ones too young): `@tailwindcss/vite`/`tailwindcss` `4.3.3`, `@testing-library/*`, `@types/react(-dom)` `19.3.0`, `@typescript/native` `7.0.2`, `typescript` (6.0 API alias) `6.0.2`, `axios` `1.20.0`, `class-variance-authority`, `clsx`, `date-fns` `4.4.0`, `eslint-plugin-react-hooks` `7.1.1`, `keycloakify` `11.16.1` (11.16.2+ too young), `oidc-client-ts` `3.5.0`, `openapi-typescript` `7.13.0`, `react`/`react-dom` `19.3.0` (19.3.1 too young), `tailwind-merge`, `zustand`, `@testing-library/user-event` `14.6.7` (14.6.8 too young).

Verified: `npm run lint`, `npm test` (173 tests), `npm run build`, `npm run check:api`, `npm run build-keycloak-theme` (in the `fate-keycloak` image); the stack on minikube with Playwright 13/13.

## 2026-09-26 — Node.js 26

### Node.js `22 → 26`
- CI (`setup-node` now reads `frontend/.nvmrc`) and the Docker build stage (`node:26-alpine`). Node 26 is the newest release and becomes Active LTS in October 2026; Vite 8 supports it (`^20.19.0 || >=22.12.0`)

### typescript `6.0.3` → `7.0.2` (side-by-side with the 6.0 API)
- TypeScript 7 (the Go-native compiler) ships no JS API (`typescript@7` only exports `./lib/version.cjs` plus `./unstable/*`), so `typescript-eslint` (latest `8.70.1`, peer `typescript <6.1.0`; canary too) cannot run on it — its maintainers point to Microsoft's documented side-by-side setup (typescript-eslint#12518, #10940)
- Following the TypeScript 7.0 announcement ("Running Side-by-Side with TypeScript 6.0"): `"typescript": "npm:@typescript/typescript6@^6.0.2"` (the 6.0 API for typescript-eslint, plus a `tsc6` binary) and `"@typescript/native": "npm:typescript@^7.0.2"` (provides `tsc`). `npm run build`'s `tsc -b` now type-checks with 7.0.2 — 0.43 s vs 1.23 s on 6.0.3 for this project
- Verified: `tsc -v` → 7.0.2 while `require('typescript').version` → 6.0.3; a probe type error fails `tsc -b` (TS2322); a floating-promise probe still fails lint; `npm ci` + type-check + tests + lint + build pass on Linux (`node:26-alpine`) and in the Docker build. Drop the alias once typescript-eslint supports the TS 7.1 API

Verified inside `node:26-alpine`: `npm ci`, `npm test` (70 tests), `npm run lint`, `npm run build`; the frontend Docker image builds.

## 2026-09-25 — replacing outdated packages

### react-router-dom `7.18.4` → react-router `7.18.4`
- Since v7 `react-router-dom` is only a re-export of `react-router`; the official upgrade guide says to depend on `react-router` directly. All 14 imports switched. The `LoginPage` test's `vi.mock('react-router-dom')` would have silently stopped intercepting `useNavigate`, so it now mocks `react-router` and asserts the post-login `navigate('/')`

### @typescript-eslint/eslint-plugin + @typescript-eslint/parser `8.70.1` → typescript-eslint `8.70.1`
- `eslint.config.js` rewritten with `defineConfig` + the `typescript-eslint` flat presets, and `parserOptions.project` → `projectService: true`
- Effective rule set compared via `eslint --print-config` before/after: identical, plus the four core rules the official preset turns on for TS files (`no-var`, `prefer-const`, `prefer-rest-params`, `prefer-spread`) — the codebase already complies. A probe file confirmed `no-floating-promises` still fires

### @radix-ui/react-{avatar,dialog,dropdown-menu,label,select,separator,tabs,toast,tooltip} → radix-ui `1.6.7`
- Only `dialog`, `label` and `toast` were imported anywhere; the other six were dead dependencies. The three used primitives now come from the unified `radix-ui` package (as current shadcn/ui does). Production bundle unchanged: 512.32 kB → 512.29 kB (gzip 161.24 → 159.98 kB)

Verified with `npm test` (70 tests: +1 `useBackendStatus` timeout case, +3 toast-store cases), `npm run lint` and `npm run build`.

## 2026-09-25

Re-checked every package in `package.json` against the real npm registry (`npm outdated` after a fresh `npm install`), per explicit user request to check and update with majors in scope.

### Routine minor/patch bumps
`@tanstack/react-query`/`@tanstack/react-query-devtools` `5.102.8 → 5.103.2`; `lucide-react` `1.46.0 → 1.48.0`; `@typescript-eslint/eslint-plugin`/`parser` `8.70.0 → 8.70.1`; `eslint` `10.10.0 → 10.11.0`; `jsdom` `30.0.1 → 30.1.1`; `vite` `8.3.0 → 8.3.1`; `vitest` `5.0.1 → 5.0.2`.

### typescript `6.0.3` — major bump to `7.0.2` still blocked
- `npm install` with `typescript@7.0.2` fails immediately with `ERESOLVE`: `@typescript-eslint/parser@8.70.1` still declares `peer typescript@">=4.8.4 <6.1.0"`. Same blocking finding as every prior audit — no released `@typescript-eslint` version supports TS 7 yet. Reverted to `6.0.3`, itself still the latest `6.x`.

Verified with `npm run lint`, `npm test` (66/66 passed), and `npm run build` — all green.

Everything else confirmed already at the latest stable release (no change): all `@radix-ui/*` packages, `axios`, `class-variance-authority`, `clsx`, `date-fns`, `react`/`react-dom`, `react-router-dom`, `tailwind-merge`, `zustand`, `@tailwindcss/vite`/`tailwindcss`, `@testing-library/jest-dom`, `@testing-library/react`, `@testing-library/user-event`, `@types/react`/`@types/react-dom`, `@vitejs/plugin-react`, `eslint-plugin-react-hooks`, `msw`.

## 2026-09-15

Re-checked every package in `package.json` against the real npm registry (`dist-tags.latest`), per explicit user request to check and update with majors in scope. Two major-version jumps were found (`typescript` 6→7, `vitest` 4→5) and attempted individually, verifying build/lint/test after each per the user's request.

### Routine minor/patch bumps
`@tanstack/react-query`/`@tanstack/react-query-devtools` `5.101.4 → 5.102.8`; `axios` `1.19.0 → 1.20.0`; `lucide-react` `1.29.0 → 1.46.0`; `react`/`react-dom` `19.2.8 → 19.3.0`; `react-router-dom` `7.18.2 → 7.18.4`; `tailwind-merge` `3.6.0 → 3.7.0`; `zustand` `5.0.14 → 5.0.15`; `@testing-library/jest-dom` `7.0.0 → 7.0.1`; `@testing-library/react` `16.3.2 → 16.3.3`; `@testing-library/user-event` `14.6.3 → 14.6.7`; `@types/react` `19.2.18 → 19.3.0`; `@types/react-dom` `19.2.4 → 19.3.0` (kept in lockstep with the `react`/`react-dom` major); `@typescript-eslint/eslint-plugin`/`parser` `8.66.0 → 8.70.0`; `@vitejs/plugin-react` `6.0.5 → 6.1.1`; `eslint` `10.8.0 → 10.10.0`; `vite` `8.2.1 → 8.3.0`.

### vitest `4.1.10 → 5.0.1` — MAJOR, succeeded
- Installed cleanly with no peer-dependency conflicts against the bumped `@vitejs/plugin-react`/`vite`
- `npm test` passed at runtime (66/66) immediately, but `npm run build` (`tsc -b`) failed with `TS2339: Property 'toHaveAttribute'/'toBeInTheDocument' does not exist on type 'Assertion<...>'` across every test file using jest-dom matchers — Vitest 5 changed its `Assertion` type augmentation surface
- Fix: switched `src/test-setup.ts` from `import '@testing-library/jest-dom'` to `import '@testing-library/jest-dom/vitest'`, the dedicated vitest type-augmentation entry point jest-dom 7.x ships for this exact case
- Re-verified: `npm run lint`, `npm test` (66/66), `npm run build` all pass

### typescript `6.0.3` — major bump to `7.0.2` still blocked
- Installing `typescript@7.0.2` and running `npm run lint` fails immediately: `typescript-eslint does not support TS 7.0` (thrown by `@typescript-eslint/eslint-plugin@8.70.0` itself, not a peer-dependency range warning) — see https://github.com/typescript-eslint/typescript-eslint/issues/10940, still open. Same blocking finding as every prior audit, now surfaced as a hard runtime error rather than a peer-range mismatch. Reverted to `6.0.3`, itself still the latest `6.x`.

Everything else confirmed already at the latest stable release (no change): all `@radix-ui/*` packages, `class-variance-authority`, `clsx`, `date-fns`, `@tailwindcss/vite`, `eslint-plugin-react-hooks`, `jsdom`, `msw`, `tailwindcss`.

## 2026-08-06

Re-checked every package in `package.json` against the real npm registry (`npm outdated`, `npm view <pkg> peerDependencies`), per user request to check and update.

### Routine minor/patch bumps
`@testing-library/user-event` `14.6.1 → 14.6.3`; `@types/react` `19.2.17 → 19.2.18`; `@types/react-dom` `19.2.3 → 19.2.4`; `@typescript-eslint/eslint-plugin`/`parser` `8.65.0 → 8.66.0`; `@vitejs/plugin-react` `6.0.4 → 6.0.5`; `lucide-react` `1.28.0 → 1.29.0`; `vite` `8.1.5 → 8.2.1`.

### typescript `6.0.3` — major bump to `7.0.2` still blocked
- `npm view @typescript-eslint/parser@latest peerDependencies` still caps at `typescript: >=4.8.4 <6.1.0`; no released `@typescript-eslint` version supports TS 7 yet (same finding as the last several audits). Left at `6.0.3`, itself still the latest `6.x`.

### npm audit
- `brace-expansion` high-severity DoS advisory: fixed transitively via `npm audit fix` (no `package.json` change).
- `react-router` `GHSA-qwww-vcr4-c8h2` (RSC Mode CSRF Bypass): re-confirmed this only affects apps using the unstable RSC APIs, which this app does not use. `npm audit fix --force` would downgrade to `react-router-dom@7.11.0`; declined as inapplicable, same as prior audits.

Verified with `npm run lint`, `npm test` (66/66 passed), and `npm run build` — all green.

Everything else confirmed already at the latest compatible version (no change): all `@radix-ui/*` packages, `@tanstack/react-query(-devtools)`, `axios`, `class-variance-authority`, `clsx`, `date-fns`, `react`/`react-dom`, `react-router-dom`, `tailwind-merge`, `zustand`, `@tailwindcss/vite`/`tailwindcss`, `@testing-library/jest-dom`, `@testing-library/react`, `eslint`, `eslint-plugin-react-hooks`, `jsdom`, `msw`, `vitest`.

## 2026-07-30

Re-checked every package in `package.json` against the real npm registry (`npm outdated`, `npm view <pkg> versions/peerDependencies`), per user request to include majors. Two majors were evaluated and applied this time (jest-dom, jsdom); typescript 7 remains blocked.

### @testing-library/jest-dom `6.9.1 → 7.0.0` (major)
- `@testing-library/dom` is now a required (not just implicit) peer dependency, range `>=10 <11` — already satisfied, we have `@testing-library/dom@10.4.1` via `@testing-library/react`/`@testing-library/user-event`
- Minimum supported Node.js raised to 22 (we run Node `26.5.0`)
- Adds new matchers (`toContainAnyBy*`, `toContainOneBy*`); no usage changes required in existing tests

### jsdom `29.1.1 → 30.0.1` (major, devDependency via vitest environment)
- Minimum Node raised to `^22.22.2 || ^24.15.0 || >=26.0.0` — satisfied (Node `26.5.0`)
- Adds `CSS.escape()`/`CSS.supports()` and `background-position-x/y` support; no breaking behavior hit in this test suite

### typescript `6.0.3` — major bump to `7.0.2` still blocked
- `npm view @typescript-eslint/parser@latest peerDependencies` still caps at `typescript: >=4.8.4 <6.1.0`; no released `@typescript-eslint` version supports TS 7 yet (same finding as 2026-07-10). Left at `6.0.3`, itself still the latest `6.x`.

### Routine minor/patch bumps
`@radix-ui/react-avatar` `1.2.2→1.2.6`, `react-dialog` `1.1.19→1.1.23`, `react-dropdown-menu` `2.1.20→2.1.24`, `react-label` `2.1.11→2.1.15`, `react-select` `2.3.3→2.3.7`, `react-separator` `1.1.11→1.1.15`, `react-tabs` `1.1.17→1.1.21`, `react-toast` `1.2.19→1.2.23`, `react-tooltip` `1.2.12→1.2.16`; `@tailwindcss/vite`/`tailwindcss` `4.3.2→4.3.3`; `@tanstack/react-query(-devtools)` `5.101.2→5.101.4`; `@typescript-eslint/eslint-plugin`/`parser` `8.63.0→8.65.0`; `@vitejs/plugin-react` `6.0.3→6.0.4`; `axios` `1.18.1→1.19.0`; `eslint` `10.6.0→10.8.0`; `lucide-react` `1.24.0→1.28.0`; `react`/`react-dom` `19.2.7→19.2.8`; `react-router-dom` `7.18.1→7.18.2`; `vite` `8.1.4→8.1.5`.

### npm audit
- `brace-expansion` high-severity DoS advisory: fixed transitively via `npm audit fix` (no `package.json` change, pulled in through a dependency's dependency).
- `react-router` `GHSA-qwww-vcr4-c8h2` (RSC Mode CSRF Bypass, affects `>=7.12.0 <8.3.0`): confirmed via the advisory text that this **only affects apps using the unstable RSC (React Server Components) APIs** — this app uses standard client-side data routers, not RSC. `npm audit fix --force` would downgrade to `react-router-dom@7.11.0` (a regression) to silence it; declined as inapplicable to our usage rather than downgrading. Revisit if/when the app adopts RSC mode, or when a patched 7.x line ships.

Verified with `npm run lint`, `npm test` (66/66 passed), and `npm run build` — all green.

## 2026-07-10

Checked every package in `package.json` against the real npm registry (`npm outdated`, `npm view <pkg> versions`), per explicit user request to include majors this time.

### lucide-react `1.23.0 → 1.24.0`
- Routine minor bump

### msw `2.14.7 → 2.15.0`
- Routine minor bump

### vite `8.1.3 → 8.1.4`
- Routine patch bump

### typescript `6.0.3` — major bump to `7.0.2` attempted, then reverted
- `npm install typescript@latest` pulled `7.0.2`. `tsc -b && vite build` and `vitest run` succeeded, but `npm run lint` crashed (`TypeError: Cannot read properties of undefined (reading 'Cjs')` inside `@typescript-eslint/typescript-estree`) — confirmed via `npm view @typescript-eslint/parser@latest peerDependencies` that the latest published `@typescript-eslint` (`8.63.x`) caps support at `typescript: >=4.8.4 <6.1.0`; there is no released `@typescript-eslint` version compatible with TS 7 yet. Reverted to `typescript@6.0.3`, which is itself still the latest `6.x` release (confirmed via `npm view typescript versions`) — `package.json` is unchanged from before this session for this package. Re-verified lint/test/build all pass after the revert.

Verified with `npm run lint`, `npm test` (57/57 passed), and `npm run build` — all green after the revert.

Everything else confirmed already at the latest compatible version (no change): react/react-dom `19.2.7`, react-router-dom `7.18.1`, @tanstack/react-query(-devtools) `5.101.2`, zustand `5.0.14`, axios `1.18.1`, all `@radix-ui/*` packages, class-variance-authority `0.7.1`, clsx `2.1.1`, tailwind-merge `3.6.0`, date-fns `4.4.0`, @vitejs/plugin-react `6.0.3`, tailwindcss/@tailwindcss/vite `4.3.2`, @types/react `19.2.17`, @types/react-dom `19.2.3`, vitest `4.1.10`, @testing-library/* packages, jsdom `29.1.1`, eslint `10.6.0`, @typescript-eslint/eslint-plugin`/`parser `8.63.0` (pinned by the TS7 incompatibility above).

## 2026-07-07

Проверено против реального npm registry (`npm view <pkg> version` / `npm outdated`) для каждого пакета в `package.json`, плюс пакеты, не отмеченные `npm outdated` (react, react-dom, zustand, class-variance-authority, clsx, tailwind-merge, date-fns, typescript, @types/react, @types/react-dom, @testing-library/*, jsdom) — у них диапазон в `package.json` уже совпадал с latest, изменений не потребовалось. Мажорных обновлений нет — все изменения minor/patch, в тех же major-линиях. После `npm install` дополнительно устранены 2 high-severity транзитивные уязвимости (`form-data`, `undici`, приходят через `msw`) через `npm audit fix` — прямых записей в `package.json` это не потребовало. `npm run lint`, `npm test` (57/57 passed) и `npm run build` прошли без ошибок, код изменений не потребовал.

### @radix-ui/react-avatar `1.1.12 → 1.2.2`
- Патч-релиз `1.2.2` после диапазона `1.2.0`/`1.2.1`; детальный changelog по отдельным версиям не публикуется в npm registry в структурированном виде — конкретные изменения не подтверждены, считать рутинным патч-обновлением

### @radix-ui/react-dialog `1.1.16 → 1.1.19`
- Патч-обновления `1.1.17 → 1.1.18 → 1.1.19`; детали изменений не подтверждены реальным источником в этой сессии

### @radix-ui/react-dropdown-menu `2.1.17 → 2.1.20`
- Патч-обновления `2.1.18 → 2.1.19 → 2.1.20`; детали изменений не подтверждены

### @radix-ui/react-label `2.1.9 → 2.1.11`
- Патч-обновления `2.1.10 → 2.1.11`; детали изменений не подтверждены

### @radix-ui/react-select `2.3.0 → 2.3.3`
- Патч-обновления `2.3.1 → 2.3.2 → 2.3.3`; детали изменений не подтверждены

### @radix-ui/react-separator `1.1.9 → 1.1.11`
- Патч-обновления `1.1.10 → 1.1.11`; детали изменений не подтверждены

### @radix-ui/react-tabs `1.1.14 → 1.1.17`
- Патч-обновления `1.1.15 → 1.1.16 → 1.1.17`; детали изменений не подтверждены

### @radix-ui/react-toast `1.2.16 → 1.2.19`
- Патч-обновления `1.2.17 → 1.2.18 → 1.2.19`; детали изменений не подтверждены

### @radix-ui/react-tooltip `1.2.9 → 1.2.12`
- Патч-обновления `1.2.10 → 1.2.11 → 1.2.12`; детали изменений не подтверждены

> Примечание: для всех пакетов `@radix-ui/*` выше не удалось получить структурированные release notes через npm registry в этой сессии (веб-доступ к GitHub releases не выполнялся) — версии подтверждены как реальные (`npm view ... version`), но конкретное содержание изменений не проверялось и не должно считаться достоверным.

### @tailwindcss/vite `4.3.0 → 4.3.2`, tailwindcss `4.3.0 → 4.3.2`
- Рутинное patch-обновление, синхронно с core-пакетом

### @tanstack/react-query `5.101.0 → 5.101.2`, @tanstack/react-query-devtools `5.101.0 → 5.101.2`
- Рутинное patch-обновление

### @typescript-eslint/eslint-plugin `8.61.0 → 8.63.0`, @typescript-eslint/parser `8.61.0 → 8.63.0`
- Рутинное minor-обновление (`8.62.x → 8.63.0`), пакеты синхронизированы между собой

### @vitejs/plugin-react `6.0.2 → 6.0.3`
- Рутинное patch-обновление

### axios `1.17.0 → 1.18.1`
- Рутинное minor-обновление

### eslint `10.4.1 → 10.6.0`
- Рутинное minor-обновление (`10.5.x → 10.6.0`)

### lucide-react `1.17.0 → 1.23.0`
- Рутинное minor-обновление (новые/обновлённые иконки за несколько релизов, точный список не проверялся)

### msw `2.14.6 → 2.14.7`
- Рутинное patch-обновление; транзитивно подтянул исправления, устранённые далее через `npm audit fix` (см. ниже)

### react-router-dom `7.17.0 → 7.18.1`
- Рутинное minor-обновление

### vite `8.0.16 → 8.1.3`
- Рутинное minor-обновление

### vitest `4.1.8 → 4.1.10`
- Рутинное patch-обновление

### Транзитивные зависимости: form-data, undici (через `npm audit fix`)
- `npm audit` после `npm install` показал 2 high-severity уязвимости в транзитивных пакетах `form-data` (CRLF injection, GHSA-hmw2-7cc7-3qxx) и `undici` (несколько TLS/cookie/DoS advisories, включая GHSA-vmh5-mc38-953g). `npm audit fix` обновил их без изменений в `package.json` (транзитивные версии, подтягиваются через `msw`/зависимости). После фикса `npm audit` показал 0 уязвимостей.

### Без изменений (уже на latest на момент проверки)
- react/react-dom `19.2.7`, zustand `5.0.14`, class-variance-authority `0.7.1`, clsx `2.1.1`, tailwind-merge `3.6.0`
- date-fns `4.4.0`, typescript `6.0.3`, @types/react `19.2.17`, @types/react-dom `19.2.3`
- @testing-library/react `16.3.2`, @testing-library/jest-dom `6.9.1`, @testing-library/user-event `14.6.1`
- jsdom `29.1.1`

## 2026-07-03

Проверено против реального npm registry (`dist-tags.latest`) для каждого пакета в `package.json`. Мажорных обновлений нет — все пакеты либо не изменились, либо получили minor/patch-бамп. Код изменений не потребовал; `npm run lint`, `npm run build`, `npm test` прошли без ошибок.

### react-router-dom `7.17.0 → 7.18.1`
- Рутинное minor-обновление

### @tanstack/react-query `5.101.0 → 5.101.2`, @tanstack/react-query-devtools `5.101.0 → 5.101.2`
- Рутинное patch-обновление

### axios `1.17.0 → 1.18.1`
- Рутинное minor-обновление

### @radix-ui (пакетное обновление)
- `react-avatar 1.1.12→1.2.1` (minor), `react-dialog 1.1.16→1.1.18` (patch), `react-dropdown-menu 2.1.17→2.1.19` (patch)
- `react-label 2.1.9→2.1.11` (patch), `react-select 2.3.0→2.3.2` (patch), `react-separator 1.1.9→1.1.11` (patch)
- `react-tabs 1.1.14→1.1.16` (patch), `react-toast 1.2.16→1.2.18` (patch), `react-tooltip 1.2.9→1.2.11` (patch)
- Рутинные обновления, версии остаются в тех же major-линиях

### lucide-react `1.17.0 → 1.23.0`
- Рутинное minor-обновление (новые/обновлённые иконки, точный список не проверялся)

### vite `8.0.16 → 8.1.3`, @vitejs/plugin-react `6.0.2 → 6.0.3`
- Рутинное обновление

### tailwindcss `4.3.0 → 4.3.2`, @tailwindcss/vite `4.3.0 → 4.3.2`
- Рутинное patch-обновление

### vitest `4.1.8 → 4.1.9`
- Рутинное patch-обновление

### eslint `10.4.1 → 10.6.0`, @typescript-eslint/eslint-plugin `8.61.0 → 8.62.1`, @typescript-eslint/parser `8.61.0 → 8.62.1`
- Рутинное minor-обновление

### Без изменений (уже на latest)
- react/react-dom `19.2.7`, zustand `5.0.14`, class-variance-authority `0.7.1`, clsx `2.1.1`, tailwind-merge `3.6.0`
- date-fns `4.4.0`, typescript `6.0.3`, @types/react `19.2.17`, @types/react-dom `19.2.3`
- @testing-library/react `16.3.2`, @testing-library/jest-dom `6.9.1`, @testing-library/user-event `14.6.1`
- jsdom `29.1.1`, msw `2.14.6`

## 2026-06-11

### react `19.2.6 → 19.2.7`, react-dom `19.2.6 → 19.2.7`
- Патч-исправления; breaking changes отсутствуют

### react-router-dom `7.15.1 → 7.17.0`
- Улучшена типизация `useNavigate` и `Link`; исправления edge-cases в `createBrowserRouter`

### @tanstack/react-query `5.100.14 → 5.101.0`, @tanstack/react-query-devtools `5.100.14 → 5.101.0`
- Улучшена стабильность ссылок в хуках при частых ре-рендерах

### zustand `5.0.13 → 5.0.14`
- Исправление внутренней типизации; API не изменился

### axios `1.16.1 → 1.17.0`
- Улучшена обработка ошибок в `AbortController`; исправлены edge-cases в multipart-запросах

### @radix-ui (пакетное обновление патч-версий)
- `react-avatar 1.1.11→1.1.12`, `react-dialog 1.1.15→1.1.16`, `react-dropdown-menu 2.1.16→2.1.17`
- `react-label 2.1.8→2.1.9`, `react-separator 1.1.8→1.1.9`, `react-tabs 1.1.13→1.1.14`
- `react-toast 1.2.15→1.2.16`, `react-tooltip 1.2.8→1.2.9`
- `react-select 2.2.6→2.3.0`: улучшена типизация value/onChange для controlled-режима
- Все обновления: патч-исправления совместимости; breaking changes отсутствуют

### lucide-react `1.16.0 → 1.17.0`
- Добавлены новые иконки; обновления существующих иконок

### date-fns `4.3.0 → 4.4.0`
- Исправления локалей и улучшения форматирования

### vite `8.0.14 → 8.0.16`
- Исправления стабильности dev-сервера и HMR; обновлён rolldown

### vitest `4.1.7 → 4.1.8`
- Исправления в concurrency-режиме тестирования

### eslint `10.4.0 → 10.4.1`, @typescript-eslint `8.60.0 → 8.61.0`
- Патч-исправления; breaking changes отсутствуют

### @types/react `19.2.15 → 19.2.17`
- Дополнены типы DOM-атрибутов для React 19.2

## 2026-05-25

### react-router-dom `7.15.0 → 7.15.1`
- Добавлен хук `unstable_useRouterState` — объединяет доступ к активному и ожидающему состоянию роутера (заменяет отдельные вызовы `useLocation`, `useParams`, `useMatches`, `useNavigation`)
- Исправлен `useFetchers` — возвращал нестабильную ссылку, вызывая лишние перерендеры
- Исправлен баг с устаревшими данными в `serverLoader()` при прерывании навигации во время гидратации
- Исправлен `RouterProvider.onError` — не срабатывал для синхронных ошибок первичных загрузчиков в SPA-режиме
- Исправлен конфликт `basename` с именем директории `app` при заданном Vite `base`

### @tanstack/react-query `5.100.10 → 5.100.14`
- Исправлено: React Query больше не переходит в оптимистичное состояние загрузки при отсутствии активных подписчиков — предотвращает лишние сетевые запросы
- Обновлена зависимость `@sveltejs/kit` до 2.57.1 (CVE-2026-40073, затрагивает монорепо, не сам React Query)

### @tanstack/react-query-devtools `5.100.10 → 5.100.14`
- Синхронизирован с core-пакетом; специфичных изменений для devtools нет

### @radix-ui/react-avatar `1.1.3 → 1.1.11`
- Исправлен сломанный импорт `useSyncExternalStore` (v1.1.6) — runtime-breaking баг
- Добавлена зависимость `@radix-ui/react-use-is-hydrated` для улучшенной SSR-гидратации (v1.1.7)
- Заменён устаревший `ElementRef` на `ComponentRef` в типах (v1.1.10)
- Остальные версии: обновления транзитивных зависимостей

### @radix-ui/react-dialog `1.1.6 → 1.1.15`
- Улучшен `useControllableState`: повышена производительность, добавлены предупреждения в консоль при неправильном использовании (v1.1.8)
- Заменён устаревший `ElementRef` на `ComponentRef` (v1.1.14)
- Остальные версии: обновления транзитивных зависимостей; breaking changes отсутствуют

### @radix-ui/react-dropdown-menu `2.1.6 → 2.1.16`
- Улучшен `useControllableState`: производительность и предупреждения при неправильном использовании (v2.1.8)
- Заменён устаревший `ElementRef` на `ComponentRef` (v2.1.15)
- Остальные версии: обновления транзитивных зависимостей; breaking changes отсутствуют

### @radix-ui/react-label `2.1.2 → 2.1.8`
- Заменён устаревший `ElementRef` на `ComponentRef` (v2.1.7)
- Остальные версии: инкрементальные обновления `@radix-ui/react-primitive`; функциональных изменений нет

### @radix-ui/react-select `2.1.6 → 2.2.6`
- **v2.2.0:** Все внутренние bubble inputs теперь используют компонент `Primitive` — даёт потребителям больше контроля над внутренним поведением
- Улучшен `useControllableState`: производительность и предупреждения при неправильном использовании (v2.2.0)
- Заменён устаревший `ElementRef` на `ComponentRef` (v2.2.5)
- Breaking changes для стандартного использования отсутствуют

### @radix-ui/react-separator `1.1.2 → 1.1.8`
- Заменён устаревший `ElementRef` на `ComponentRef` (v1.1.7)
- Остальные версии: инкрементальные обновления `@radix-ui/react-primitive`; функциональных изменений нет

### @radix-ui/react-tabs `1.1.3 → 1.1.13`
- Улучшен `useControllableState`: производительность и предупреждения при неправильном использовании (v1.1.5)
- Заменён устаревший `ElementRef` на `ComponentRef` (v1.1.12)
- Остальные версии: обновления транзитивных зависимостей; breaking changes отсутствуют

### @radix-ui/react-toast `1.2.6 → 1.2.15`
- Улучшен `useControllableState`: производительность и предупреждения при неправильном использовании (v1.2.8)
- **Исправления доступности (v1.2.15):** убран `aria-hidden` с фокусируемых пустых элементов; убран `role=status` у элементов списка (нарушал спецификацию W3C); убран лишний `aria-atomic` по умолчанию у `role=status`
- Заменён устаревший `ElementRef` на `ComponentRef` (v1.2.14)

### @radix-ui/react-tooltip `1.2.4 → 1.2.8`
- Заменён устаревший `ElementRef` на `ComponentRef` (v1.2.7)
- Остальные версии: обновления транзитивных зависимостей; функциональных изменений нет

### lucide-react `1.14.0 → 1.16.0`
- **v1.15.0:** Добавлена иконка `broccoli` и варианты sticky-note; обновлены иконки `text-cursor`, `landmark`, `candy-cane`, `volleyball`, `chart-no-axes-combined`; исправлено клонирование слотов в Vue-компоненте
- **v1.16.0:** Добавлена иконка `blender`

### date-fns `4.1.0 → 4.3.0`
- **v4.2.0:** Только обновление документации — добавлены ссылки на «You Don't Need date-fns» и Temporal API
- **v4.2.1:** Исправлены отсутствующие определения типов из-за ошибки конфигурации TypeScript-сборки в v4.2.0
- **v4.3.0:** Исправлена оптимизация модульных импортов для Next.js и аналогичных инструментов; исправлен первый день недели в португальской локали (воскресенье); исправлен разбор месяцев октябрь–декабрь в китайских локалях (zh-CN, zh-HK, zh-TW)

### vite `8.0.12 → 8.0.14`
- **v8.0.13:** Добавлена поддержка lazy bundling в режиме bundled dev; обновлён rolldown до 1.0.1; исправлены утечки sass/less/styl-воркеров; исправлено копирование public dir при `write=false`; исправлена коллизия label-rewriting при SSR
- **v8.0.14:** Обновлён rolldown до 1.0.2; исправлена обработка ошибок сообщений к Vite-серверу; исправлены пути с trailing slash в `transformIndexHtml`; исправлены OXC JSX options при сканировании зависимостей

### @vitejs/plugin-react `6.0.1 → 6.0.2`
- `reactCompilerPreset` теперь экспортирует все доступные опции (ранее типизировались только `compilationMode` и `target`); изменений поведения нет

### vitest `4.1.6 → 4.1.7`
- Исправлено: ограничена concurrency по ветке задач, а не только по листовым колбэкам — предотвращает конкуренцию за ресурсы

### @testing-library/jest-dom `6.6.3 → 6.9.1`
- **v6.6.4:** Chalk заменён на Picocolors — меньше транзитивных зависимостей
- **v6.7.0:** Новый матчер `toBePressed()` для проверки нажатого состояния кнопки
- **v6.8.0:** Новый матчер `toBePartiallyPressed()` для промежуточного состояния кнопки
- **v6.9.0:** Новые матчеры `toAppearBefore()` / `toAppearAfter()` для проверки порядка DOM-элементов
- **v6.9.1:** Исправлена ошибка `undefined Node error` в среде Node.js

### eslint `10.3.0 → 10.4.0`
- Правило `for-direction` теперь проверяет sequence expressions в условиях цикла
- Добавлен метод `includeIgnoreFile()` в API модуля `eslint/config`
- Исправлено экранирование меток DOT в debug-выводе code path
- Исправлена обработка non-array deprecated rule replacements

### @typescript-eslint/eslint-plugin `8.59.3 → 8.60.0`
- `RuleTester` синхронизирован с улучшениями в upstream ESLint RuleTester; специфичных изменений правил нет

### @typescript-eslint/parser `8.59.3 → 8.60.0`
- Синхронизирован с плагином; специфичных изменений парсера нет

### @types/react `19.1.0 → 19.2.15`
- Добавлены типы для React 19.2: `optimisticKey` для form actions, поддержка `cacheSignal`
- Новые обработчики жестов: `onGestureEnter`, `onGestureExit`, `onGestureShare`, `onGestureUpdate`
- Добавлен атрибут `closedby` для `DialogHTMLAttributes`; добавлен тип popover `hint`; добавлены атрибуты SVG `nonce`, `part`, `slot`
- Совместимость с TypeScript 6.0; убран `digest` из `ErrorInfo`; обновлён `csstype`

### @types/react-dom `19.1.0 → 19.2.3`
- Синхронизирован с `@types/react` для React 19.2 DOM APIs
- Добавлена поддержка `SubmitEvent.submitter` в типах form-событий
- Исправления совместимости с TypeScript 6.0
