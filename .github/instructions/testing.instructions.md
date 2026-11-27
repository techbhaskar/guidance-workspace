---
applyTo: "**/*"
---

# Testing instructions

Use the repository's existing test framework, fixtures, naming conventions, and verification commands.

## Test scope

- Write focused tests for observable behavior, including success, loading/async, empty, validation, not-found/conflict, authorization, rollback, and external-failure cases.
- Test behavior at the smallest layer that proves it:
  - Unit tests for pure/domain logic and isolated application behavior.
  - Component tests for user-visible state and interactions.
  - API/controller tests for transport mapping, validation, status codes, and HTTP contracts.
  - Integration tests for Spring wiring, transactions, persistence, migrations, routing, and framework configuration.
  - End-to-end tests only for critical workflows that cannot be verified reliably through lower layers.
- Keep tests close to the code or project convention they verify and name them by behavior, not implementation.
- Add or update tests for every changed behavior, regression, and important boundary case. Do not weaken or delete assertions merely to make a suite pass.

## Determinism and isolation

- Prefer deterministic data and fixed fixtures. Avoid real external services, wall-clock assumptions, random order, shared mutable state, and timing-sensitive sleeps.
- Isolate test state, environment variables, databases, queues, and process-global configuration.
- Mock at meaningful boundaries such as HTTP, databases, identity providers, queues, or filesystem services. Do not mock the behavior under test or assert implementation details unnecessarily.
- Stub network and time dependencies through established test APIs. Use fake clocks or dependency boundaries when they are already supported.
- Keep test setup short and explicit. Shared fixtures are acceptable only when immutable or isolated per test.
- Avoid tests that depend on execution order or the presence of developer machines/services.

## Framework and user behavior

- Use framework-supported TestBed, component harness, mock HTTP, and router testing patterns for Angular behavior. Assert visible output and interactions before implementation details.
- Use JUnit, MockMvc, Spring slices, Testcontainers, or the project's existing Spring test setup when testing Java services. Test authorization and tenant boundaries explicitly.
- Use repository fixtures and parameterized database APIs for database behavior. Do not construct SQL from test-generated untrusted values.
- For async behavior, wait on framework-supported observables/signals or test utilities. Explicitly test loading, stale-result, cancellation, timeout, and error transitions where relevant.
- Test security boundaries and sensitive-data handling whenever authentication, authorization, validation, uploads, redirects, exports, or logging changes.

## Test quality

- Use Arrange/Act/Assert or the repository's equivalent naming and structure.
- Assert one meaningful outcome or a small coherent group of outcomes. Avoid brittle snapshots of large implementation structures.
- Cover important boundaries and failure cases, not every private method or trivial getter.
- Keep tests maintainable; extract setup/helpers when they improve clarity, not merely to shorten code.
- Preserve existing behavior and avoid replacement tests that only confirm the new implementation.
- Do not include real secrets, customer data, personal data, live endpoints, or credentials in tests or fixtures.

## TDD and verification

- For behavioral changes, add or update a focused test before or alongside implementation; if following TDD, confirm the test fails for the intended reason before applying the fix.
- Run the smallest relevant test target first, then applicable formatters, linters, type checks, builds, integration suites, or CI validation.
- Investigate failures rather than assuming they are unrelated. Report exact commands and outcomes, including unavailable or blocked checks.
- Do not claim completion until the applicable definition-of-done checklist and relevant verification evidence are satisfied.
