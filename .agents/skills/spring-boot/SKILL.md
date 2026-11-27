---
name: spring-boot
description: Apply repository-aligned practices when implementing or troubleshooting Spring Boot services.
---

# Spring Boot skill

1. Confirm the Spring Boot and Java versions from the build files before using framework APIs.
2. Trace the existing request flow through controller, application/service, domain, and persistence code.
3. Keep controllers focused on HTTP concerns; put business rules in the established application or domain layer.
4. Use constructor injection and the repository's established validation, error mapping, and transaction conventions.
5. Avoid exposing persistence entities directly as public API contracts unless that is an explicit existing project convention.
6. Add focused tests at the layer that best verifies the behavior; use integration tests for wiring, persistence, or transaction behavior.
7. Run the narrowest relevant test and build checks; report any checks not run.
