---
name: sql-optimization
description: Diagnose and improve SQL performance using query plans and measured workload evidence.
---

# SQL optimization skill

1. Confirm the database engine/version and capture the actual query and representative parameters.
2. Inspect the execution plan using safe, environment-appropriate tooling; avoid running expensive diagnostics against production without authorization.
3. Use evidence from the plan and workload to identify scans, joins, sorts, cardinality estimates, and repeated queries.
4. Consider indexes, query shape, selectivity, pagination, and write overhead together; do not add indexes speculatively.
5. Preserve result semantics, ordering guarantees, transaction behavior, and parameterization.
6. Compare performance with representative data and validate the plan after changes.
7. Document trade-offs and provide a migration if a schema change is needed.
