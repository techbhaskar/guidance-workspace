# Coding standards

These are cross-project defaults. Follow the adopting application's actual toolchain, versions, architecture, and conventions; use technology-specific guidance only when applicable.

## General

- Prefer readable, cohesive changes over clever abstractions. Keep responsibilities focused and names consistent with the domain.
- Avoid unrelated refactors, duplicated logic, unnecessary dependencies, and speculative architecture.
- Make invalid states difficult to represent, validate untrusted data at boundaries, and handle failures explicitly.
- Preserve compatibility unless the requirement explicitly calls for a breaking change.

## Frontend

- Follow the application's framework, design system, component, state, and styling patterns.
- Use strict types for data crossing boundaries and provide deliberate loading, empty, success, and error states.
- Preserve accessibility, responsive behavior, and keyboard operability. Do not rely on client-side controls for authorization.
- Avoid unsafe DOM access and untrusted HTML rendering.

## Backend

- Keep transport, application, domain, and persistence responsibilities aligned with the existing architecture.
- Prefer explicit dependency injection, boundary validation, stable API contracts, and consistent error mapping.
- Define transaction boundaries around use cases that require atomicity. Do not hide failures behind broad catches or success-shaped fallbacks.
- Apply design patterns and SOLID principles pragmatically; do not introduce abstractions without a real need.

## Database

- Follow the configured engine, migration, and query conventions.
- Parameterize untrusted values; preserve data, result semantics, and compatibility through explicit migrations.
- Add constraints for documented invariants and indexes for demonstrated query patterns. Measure before optimizing.

## Security, testing, and performance

- Enforce authentication and authorization on the server, use least privilege, and keep secrets and sensitive data out of source, logs, tests, and responses.
- Add focused, deterministic tests for changed behavior and important boundary or failure cases. Test observable behavior at the smallest useful layer.
- Use existing formatters, linters, test runners, and build tools rather than introducing competing tooling.
- Optimize based on representative measurements. Record material trade-offs and avoid unverified performance claims.

## Guidance map

- Detailed technology guidance lives in `.github/instructions/`.
- Role-specific workflows live in `.github/agents/`.
- Repeatable specialist procedures live in `.agents/skills/`.
- These resources supplement the adopting application's own standards; resolve conflicts in favor of confirmed project requirements and conventions.
