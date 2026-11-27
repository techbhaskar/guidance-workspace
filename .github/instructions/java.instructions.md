---
applyTo: "**/*.java"
---

# Java instructions

Use the repository-aligned Spring Boot practices as the default baseline. For framework APIs, confirm the configured Java, Spring Boot, and Spring Framework versions from the build files before implementing.

## Versions and project structure

- Java 21 LTS is a supported baseline. Verify the application's configured toolchain and use the latest approved 21.0.x update when targeting Java 21. Preserve any additional Java versions explicitly supported by the project.
- Follow the existing build tool, package layout, formatter, nullability conventions, dependency versions, and naming patterns.
- Inspect nearby controller, application-service, domain, repository, and test code before introducing a new abstraction or framework pattern.
- Trace changes through the complete request flow and update only the layers required by the behavior.
- Keep changes focused; do not migrate framework versions or refactor package structure as part of an unrelated change.

## Classes and Spring components

- Prefer clear, cohesive classes and methods over inheritance or speculative abstractions.
- Use constructor injection for Spring-managed dependencies. Keep constructor signatures small and make required dependencies explicit.
- Prefer `@RestController` or the established HTTP component type for transport concerns only.
- Keep controllers responsible for request/response mapping, HTTP concerns, and delegation. Do not place business rules or persistence orchestration in controllers.
- Put reusable business behavior in the established application/service or domain layer. Keep persistence adapters responsible for data access and mapping.
- Prefer immutable DTOs or records for API contracts and domain-boundary data when the configured Java/Spring versions support them consistently.
- Do not expose JPA entities or persistence internals as public API contracts unless that convention is explicit and the data shape is intentionally stable.
- Keep configuration in typed configuration properties or the project's established configuration mechanism. Do not read or interpret secrets ad hoc in business logic.

## HTTP APIs and boundary validation

- Define explicit request DTOs and response DTOs. Validate all untrusted request fields at controller or application boundaries with the project's validation framework.
- Validate required fields, formats, lengths, enum values, collection sizes, paging parameters, and identifier ownership where applicable.
- Map validation and domain failures to consistent HTTP status codes and stable problem/error contracts. Do not leak implementation details or persistence exceptions in API responses.
- Keep `404`, `409`, `422`, and authorization responses consistent with the application's existing API conventions.
- Use pagination and bounded collection sizes for list operations. Avoid unbounded reads and response payloads.
- Preserve API compatibility for existing clients. Additive changes are preferred; for breaking contract changes, coordinate versions and rollout.

## Services, transactions, and persistence

- Define transaction boundaries around use cases that require atomic operations. Prefer placing `@Transactional` on application services rather than controllers or repositories.
- Use read-only transactions for read-only use cases when the application convention supports it.
- Keep database and external-service calls out of domain entities unless the established architecture explicitly permits it.
- Use repository abstractions consistently and return domain/application types rather than accidentally exposing persistence entities.
- Handle optimistic locking, constraint violations, and concurrent updates deliberately; translate infrastructure failures at the appropriate application boundary.
- Keep transaction methods small enough to avoid holding locks or remote calls unnecessarily.

## Exceptions, resources, and logging

- Use domain-specific or application-specific exceptions for expected business failures. Use Spring exception handling or the project's established advice/interceptor mechanism for consistent responses.
- Do not catch exceptions only to suppress, log, and rethrow the same failure. Preserve the original cause and add context only when useful.
- Close streams, clients, executors, and other resources using try-with-resources or framework-managed lifecycles.
- Use domain-appropriate types and nullability conventions. Avoid returning `null` where `Optional`, a result type, an empty collection, or an explicit failure is established.
- Do not log secrets, credentials, tokens, authorization headers, sensitive personal data, SQL parameter values, or full uploaded content.
- Log stable event/operation context and exception types at appropriate levels. Never log an access token or database secret.

## Spring configuration and lifecycle

- Confirm bean scopes and injection contexts before use. Avoid field injection and hidden global mutable state.
- Prefer configuration properties with validation for startup configuration.
- Fail fast for required environment/configuration values according to the application's startup convention.
- Use framework-managed executors, schedulers, and HTTP clients with appropriate timeouts and limits.
- Make asynchronous behavior explicit and testable. Propagate cancellation/context or bounded work as established by the application.

## Design patterns and SOLID

- Choose a design pattern only when it solves a demonstrated design problem. Prefer the simplest implementation that fits existing code; do not add pattern-shaped layers, interfaces, factories, or abstractions speculatively.
- Apply SOLID as practical design checks, not a requirement to split every class:
  - **Single Responsibility:** keep a class cohesive around one reason to change; separate transport, use-case, domain, and persistence responsibilities where the code has distinct responsibilities.
  - **Open/Closed:** use a stable extension point when supported variation is expected; do not build plugin frameworks for hypothetical future requirements.
  - **Liskov Substitution:** subtypes must preserve the behavioral contract of their base type. Prefer composition when inheritance would require surprising overrides or weakened guarantees.
  - **Interface Segregation:** keep interfaces focused on the needs of their consumers; avoid broad service/repository interfaces that expose unrelated operations.
  - **Dependency Inversion:** keep business policy independent of infrastructure where the project's architecture benefits from it; use constructor-injected ports/adapters when they clarify a real boundary, not for every class.
- Prefer composition and explicit dependencies over deep inheritance, static service locators, or hidden global state.
- In Spring applications, use dependency injection and configuration as the framework's composition mechanisms. Avoid manually creating Spring-managed collaborators or introducing duplicate factories/providers without a clear lifecycle or variability need.
- Common patterns such as Strategy, Adapter, Decorator, and Factory are appropriate when there are real alternatives, external boundaries, or construction rules to encapsulate. Name the problem the pattern addresses and keep its API smaller than the complexity it removes.
- Keep abstractions aligned with a stable domain or application concept. Do not create one-implementation interfaces solely to mock tests; mock or fake at meaningful external boundaries.

## Performance and code optimization

- Preserve correctness and clarity first. Do not optimize based on intuition alone: identify the user-visible or operational bottleneck, capture a baseline, and use representative profiling or measurements before changing code.
- Prefer improving algorithmic complexity and eliminating unnecessary work before low-level micro-optimizations.
- For Java runtime issues, use available production-safe telemetry or profiling (for example, Java Flight Recorder) and representative workloads. For repeatable microbenchmarks, use the project's approved benchmark tooling rather than ad hoc timing loops.
- For database-backed paths, inspect generated queries and query plans when appropriate. Prevent N+1 queries, select only needed columns, bound result sizes, paginate large reads, and add indexes only for demonstrated query patterns and documented invariants.
- Avoid repeated serialization, parsing, allocation, or remote calls when evidence shows they are material. Do not trade type safety, encapsulation, or readability for speculative allocation savings.
- Reuse HTTP clients and other expensive thread-safe resources through their managed lifecycle. Set explicit connection, response, and request timeouts; bound retries, concurrency, queues, and payload sizes.
- Add caching only for data with understood freshness, invalidation, consistency, tenancy, and memory bounds. Never cache authorization decisions or tenant-sensitive values without including the security scope in the cache key and lifecycle.
- Use asynchronous or parallel execution only when the work is independent and the measured workload benefits. Keep executors bounded, propagate failures and cancellation, and avoid blocking calls on event-loop or request threads.
- For hot paths, add a focused benchmark or performance regression check where the repository supports one. Re-run the same workload after the change and report the before/after evidence and relevant trade-offs.

## Java testing

- Add focused unit tests for domain/application behavior and integration tests for Spring wiring, validation, transactions, persistence, and HTTP mapping.
- Use JUnit and MockMvc or the repository's established test framework. Use `@SpringBootTest`, slice tests, and Testcontainers only when the behavior genuinely requires them.
- Mock external boundaries, not the behavior under test. Assert observable outcomes, status codes, returned data, and state transitions.
- Test authorization, validation failures, not-found/conflict cases, transaction rollback, and important concurrency behavior where relevant.
- Run the narrowest Maven or Gradle test target first, then the applicable build/check task.
