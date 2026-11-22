---
name: vueuse-functions
description: Discover, select, and correctly use VueUse composables when VueUse functionality is relevant or requested in a Vue/Nuxt project; respect installed versions and existing patterns.
license: MIT
metadata:
    author: SerKo <https://github.com/serkodev>
    version: "1.0"
compatibility: Vue/Nuxt projects with compatible installed VueUse packages; verify exact Vue, VueUse, and Nuxt versions before selecting APIs.
---

# VueUse Functions

## When to Apply

- Use when the task involves VueUse, requests a composable recommendation, or needs functionality for which an existing VueUse composable is a relevant option. Do not trigger for every Vue/Nuxt task or require a VueUse-first search.
- Prefer the project's existing patterns, imports, and dependencies. Never introduce a VueUse composable merely to replace simpler, already-correct native Vue, Nuxt, or browser code.
- Do not install or upgrade VueUse, integration packages, peer dependencies, or polyfills without explicit authorization. Installation sections and external-script examples in references are informational, not permission to add dependencies.
- The catalog's upstream `Invocation` labels are selection hints, subject to these rules and project/user instructions:
  - `AUTO`: Consider when relevant and supported by installed dependencies; not an instruction to introduce it automatically.
  - `EXTERNAL`: Requires the corresponding installed package and any peer dependencies. If absent, use an existing alternative or ask for authorization when genuinely needed.
  - `EXPLICIT_ONLY`: Use only when explicitly requested by the user.

## Version and Import Checks

- Resolve the actual app/workspace's Vue, VueUse (including companion packages), and Nuxt versions from its manifest, lockfile, and installed packages when available. A dependency range is not an exact installed version.
- The catalog and bundled type declarations are an upstream snapshot, not a guarantee that an export, option, overload, or behavior exists in the project. Check installed exports/types/source or official documentation matching that version when uncertain; do not copy newer APIs into older projects or upgrade to fit an example.
- Keep established explicit imports or configured auto-imports. Companion packages such as `@vueuse/integrations`, `@vueuse/router`, and `@vueuse/math` are not implied by `@vueuse/core`. Many examples also use Vue 3.5's `useTemplateRef`; on older Vue, retain the project's supported template-ref pattern.
- If version evidence is missing, state the uncertainty and avoid version-dependent changes until verified.

## Nuxt and SSR Boundaries

- Prefer Nuxt's `useState` for serializable, request-isolated shared state and its `useFetch` / `useAsyncData` for SSR data fetching and payload hydration. Do not replace them with VueUse `useAsyncState`, `computedAsync`, or `useFetch` without a concrete requirement those Nuxt primitives do not meet. Nuxt's `useFetch` and Nitro's server `useStorage` are distinct from the same-named VueUse functions; use explicit VueUse imports when intentionally needed.
- Never place request/user-specific mutable state, refs, caches, cookie instances, or subscriptions in server module scope. `createGlobalState` examples are for client-only sharing unless the factory and all captured state are isolated per app/request. Prefer Nuxt state primitives or the existing SSR-configured Pinia stores for server-rendered shared state.
- `createSharedComposable` has a non-sharing server fallback in newer VueUse versions; verify the installed implementation. That fallback neither isolates state already captured outside the factory nor provides Nuxt payload hydration. Do not use it as a request-scoped store.
- `useLocalStorage`, `useSessionStorage`, and VueUse `useStorage` persist browser-only state, not SSR request state. Server defaults can differ from stored client values. When storage affects rendered HTML, keep initial server/client output consistent and defer reading until mount (for example, `initOnMounted` if supported by the installed version), or use an appropriate client-only boundary. See [useStorage](references/useStorage.md).
- Browser composables may return safe defaults during SSR, but this does not guarantee hydration safety. Check the specific API and version. Keep direct `window`, `document`, `navigator`, and storage access inside mounted hooks or client-only boundaries; preserve cleanup and supported fallback behavior. Do not introduce browser-dependent effects or shared listeners at server module scope.

## Responsibility Boundaries

- `vueuse-functions`: VueUse composable discovery, selection, imports, and correct usage.
- `vue-best-practices`: Vue component design, reactivity, and composable/component data flow; `vue-options-api-best-practices` when the project uses Options API.
- `nuxt`: SSR, hydration, request/server boundaries, and Nuxt-specific primitives.
- `vue-pinia-best-practices`: Pinia stores and their architecture; do not replace stores with VueUse global state by default.
- `vue-testing-best-practices`: Vue component testing; `vue-debug-guides` for Vue diagnostics.
- `nuxt-ui` and `interface-design`: UI components and interface design. Keep general Vue, testing, and UI architecture guidance in those skills.

## Function Discovery

The [function catalog](references/catalog.md) is a **searchable index**, not required reading. Do not load it in full.

1. If the composable name is known, open only its `references/<name>.md` file, relative to this skill directory. Skip the catalog.
2. If the name is unknown, search `references/catalog.md` with `rg -n -i` using relevant keywords. Read only matching entries, not the full catalog.
3. Compare relevant candidates by purpose and `Invocation` label, then read only the selected function's reference (and a competing candidate only if needed).
4. Apply the version, package, existing-pattern, and Nuxt/SSR rules above. A catalog match is not proof the function exists in the project's installed version.
5. If the catalog has no suitable match, check verified installed APIs or version-matched official documentation. Do not assume the snapshot is exhaustive.
