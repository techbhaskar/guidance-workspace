---
applyTo: "**/*.{ts,html,scss,css}"
---

# Angular instructions

Use the official Angular developer guidance from https://skills.sh/angular/skills/angular-developer as the preferred baseline, adapted to the repository's confirmed Angular version and conventions.

## Version and project conventions

- First inspect the installed Angular CLI/framework version, workspace configuration, and nearby implementations. Do not introduce APIs, syntax, or package patterns that the configured version does not support.
- Preserve the application's existing architecture and migration state. Do not change framework versions, standalone/module structure, form strategy, state management, or styling approach unless the task explicitly requires it.
- Use the Angular CLI for scaffolding components, directives, pipes, routes, services, and migrations. Use project-local tooling and scripts rather than competing generators or formatters.
- Keep changes focused; do not combine modernization or framework migration with unrelated behavior changes.

## Components and templates

- Keep components focused and colocate template logic with presentation. Place reusable business rules in established services or domain modules.
- Prefer standalone APIs and modern Angular patterns only where the project's existing architecture and Angular version support them.
- Use signal-based inputs, outputs, queries, and state when those APIs fit an existing signal-oriented application. Otherwise follow the application's established pattern rather than mixing strategies arbitrarily.
- Keep template expressions cheap. Avoid building, filtering, sorting, or transforming collections directly in templates; derive reactive values with `computed()`, a pipe, or a focused component.
- Prefer built-in control flow, binding, and change-detection patterns over imperative DOM manipulation.
- Model loading, empty, success, and error states explicitly. Prevent stale or duplicate async updates where the UI can be retriggered.
- Keep layout and behavior stable across responsive states and avoid unnecessary `@defer`/lazy-loading changes outside the requested scope.

### Component lifecycle

- Initialize component state and dependencies through field initialization or constructor injection. Do not perform HTTP or other asynchronous work in the constructor.
- Start work in an appropriate lifecycle or injection context: use `input()`/signal dependencies and reactive APIs for parameter changes, `ngOnInit()` for one-time setup on apps that use lifecycle hooks, or route resolvers for navigation-time data fetching.
- For `HttpClient` and ordinary RxJS subscriptions, put HTTP call ownership in a focused service and expose an explicit result, loading, empty, and error state to the component.
- When the configured Angular version supports it, prefer `resource()`, `httpResource()`, or another established reactive async primitive for API state. Otherwise use the project's existing `HttpClient`/Observable pattern.
- Do not manually subscribe where `AsyncPipe`, `resource()`, or an Angular HTTP resource can bind and update state directly.
- Clean up subscriptions and resources predictably. Prefer `takeUntilDestroyed()` with `DestroyRef` or framework-managed async primitives; use `ngOnDestroy()` for explicit cleanup that no framework mechanism handles.
- Use `afterNextRender()`, `afterRenderEffect()`, or another post-render lifecycle API for browser-only DOM integrations. Do not perform browser-only work during SSR or before the view has been initialized.
- Do not call a backend from a getter, computed function, template expression, or change-detection hook.
- Reuse route data or resolved values when navigation already provides them; do not trigger duplicate API requests for the same view.

## State, data, HTTP, and forms

- Use strict types and explicit interfaces for component inputs, outputs, HTTP responses, route data, and application state. Avoid `any` and unvalidated casts.
- Prefer the project's existing reactivity and state-management pattern. Keep state ownership clear and derive dependent state instead of maintaining duplicate sources of truth.
- Use Angular's established HTTP APIs, interceptors, and error handling. Validate and normalize external or backend data at application boundaries.
- Use Signal Forms for a new form only when the configured application uses Angular v22 or later. Otherwise use the form strategy already present in the application: template-driven forms for simple existing cases and reactive forms for complex existing cases.
- Reuse validators and boundary mappings instead of duplicating business rules between components and services.

## Dependency injection and routing

- Follow the established dependency-injection pattern. Use `inject()` in supported injection contexts or constructor injection consistently with nearby code.
- Use services for reusable application behavior and keep providers scoped to the least broad lifetime the feature requires.
- Follow existing route definitions, lazy-loading strategy, resolvers, guards, and outlet patterns.
- Implement route guards only as server-backed navigation aids or UX controls; never treat client-only route checks as authorization.

## Accessibility, security, and styling

- Use semantic HTML, explicit labels, visible focus states, keyboard-operable controls, meaningful alternative text, and appropriate ARIA only where native semantics are insufficient.
- Preserve the project's design system and component styling/encapsulation conventions. Keep responsive behavior and layout changes accessible and intentional.
- Never bind untrusted HTML or bypass Angular's template security. Use `textContent`/text bindings or a maintained sanitization API for non-element content; do not place secrets or authorization decisions in client-side code.
- Protect XSRF-sensitive operations, validate server-side authorization, and avoid logging tokens, credentials, personal data, or sensitive payloads.
- Clean up subscriptions, listeners, timers, effects, and DOM integrations using lifecycle and reactivity patterns supported by the installed Angular version.

## Testing and verification

- Add focused tests for changed component behavior, state transitions, inputs/outputs, HTTP handling, routing, and important accessibility interactions.
- Use the repository's configured Angular test runner and existing fixtures or harnesses. Prefer observable behavior and deterministic async handling over implementation-detail assertions.
- Run the smallest relevant test or build target first. After implementation, run `ng build` for the affected workspace and report any unavailable or blocked checks.
