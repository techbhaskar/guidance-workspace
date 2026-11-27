---
applyTo: "**/*.{sql,java,ts}"
---

# Database instructions

Confirm the database engine/version, schema-management tool, and data-access approach from the project before designing or changing schema or queries. Follow the engine's supported features and the application's established conventions.

## Schema and data modeling

- Model entities, relationships, nullability, and lifecycle from documented domain invariants. Prefer database constraints for invariants that must hold across all writers.
- Use appropriate primary keys, foreign keys, unique constraints, check constraints, and deletion behavior. Make nullability and default semantics explicit.
- Choose data types and precision deliberately for identifiers, money, timestamps, text, and binary data. Avoid lossy conversions and ambiguous time-zone assumptions.
- Normalize by default to preserve consistency. Denormalize only to meet a demonstrated read or reporting need, and document how duplicated data stays consistent.
- Treat schema changes as compatibility changes. Preserve existing data, account for old and new application versions during rollout, and include backfill/rollback considerations where applicable.
- Keep migrations small, explicit, reviewable, and ordered according to repository conventions. Never rewrite a migration that may already have been applied; create a forward migration.
- Avoid destructive operations, implicit data truncation, and long blocking changes without an approved rollout plan.

## Query safety and correctness

- Use parameterized queries, prepared statements, ORM parameters, or the repository's safe query APIs. Never concatenate untrusted values into SQL.
- For dynamic identifiers or sort directions that cannot be bound as values, map input through a strict allowlist; do not treat escaping as a substitute.
- Select only required columns and rows. Avoid `SELECT *` in stable application queries and avoid loading large object graphs or payloads unnecessarily.
- Preserve result semantics, null behavior, ordering guarantees, and transaction behavior when changing query shape. Specify a deterministic `ORDER BY` when callers rely on ordering or when paginating.
- Use set-based operations where they are clearer and more efficient than row-by-row database round trips. Avoid N+1 query patterns.
- Use bounded pagination for large result sets. Prefer keyset/seek pagination for deep or frequently changing result sets when supported by the workload and API contract.
- Make uniqueness, idempotency, and concurrent-write behavior explicit. Use constraints and appropriate locking/versioning rather than relying only on a prior read.
- Avoid broad exception catches around database calls. Translate known constraint and connection failures at the appropriate application boundary without hiding the original cause.

## Transactions and concurrency

- Define transaction boundaries around complete use cases that require atomicity. Keep transactions short and avoid holding locks across network calls, user interaction, or slow computation.
- Use the isolation level and locking behavior appropriate to documented consistency requirements. Do not raise isolation or add explicit locks speculatively.
- Handle deadlocks, serialization failures, optimistic-lock conflicts, and retries according to the engine and application conventions. Retry only safe, idempotent operations and use bounded backoff.
- Do not assume a transaction spans multiple databases, queues, or external services. Use an established outbox, saga, or compensation approach only when cross-system consistency is required.
- Verify connection pooling, transaction propagation, and read/write routing when changes cross service or repository boundaries.

## Indexing and query performance

- Optimize from evidence, not intuition. Capture the actual query, representative parameters and data volume, and a baseline before changing query or schema.
- Inspect the engine-appropriate execution plan and runtime measurements when safe. Look for scans, join strategies, sorts, spills, row-estimate errors, repeated queries, and excessive reads.
- Design indexes for demonstrated filters, joins, ordering, and uniqueness. Consider selectivity, column order, included/covering columns, storage, and write amplification.
- Do not add indexes speculatively or duplicate existing index coverage. Every index adds storage and write/maintenance cost; justify it with workload evidence.
- Consider query shape and cardinality before adding indexes: filter early where semantics permit, avoid unnecessary casts/functions on indexed predicates, and keep predicates sargable when possible.
- Avoid unbounded scans, result sets, and expensive aggregation on request paths. Use appropriate pagination, batching, and resource limits.
- Treat caching and materialized/denormalized data as consistency design decisions. Define freshness, invalidation, tenant scope, and retention before introducing them.
- Validate the changed plan and compare performance using representative data after changes. Record relevant trade-offs and results; do not claim a performance gain without measurements.
- Do not run costly plans, profiling, index rebuilds, or load diagnostics against production without explicit authorization and an appropriate safety plan.

## Security and operations

- Enforce least privilege for database users and services. Separate read-only access from write/admin operations where the application supports it.
- Never store secrets in schema, migrations, fixtures, SQL comments, or logs. Keep credentials in the approved secret-management mechanism.
- Minimize sensitive data collected and retained. Avoid returning, logging, or copying fields that are not required.
- Bound query execution time, result size, batch size, and connection usage according to application and engine capabilities.
- Review cascade behavior, retention/deletion, backup, restore, and migration locking implications for changes to sensitive or high-volume tables.
- Use only engine-supported syntax and features. Do not assume SQL Server, PostgreSQL, MySQL, or SQLite semantics are interchangeable.

## Verification

- Add or update tests for migrations, constraints, query results, parameterization-sensitive behavior, transaction boundaries, and persistence edge cases.
- Use the project's established database test setup; isolate test data and avoid requiring a live external database unless integration behavior specifically needs it.
- Validate migrations against the target engine/version and inspect generated SQL or query plans where applicable.
- Run the narrowest relevant persistence tests first, then applicable migration, integration, and build checks. Report commands, outcomes, and any checks that could not be run.
