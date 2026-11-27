---
name: root-cause-analysis
description: Trace a reported defect from reproducible symptoms to a verified underlying cause.
---

# Root-cause analysis skill

1. Define the observed and expected behavior, affected scope, and available reproduction steps.
2. Reproduce the issue with the narrowest practical test or diagnostic; record relevant inputs and environment.
3. Trace the execution path across boundaries and inspect evidence such as logs, state, and test results.
4. Form a specific hypothesis and test it; avoid changing several variables at once.
5. Identify the underlying cause rather than masking symptoms with broad catches, retries, or defaults.
6. Implement the smallest safe correction and add a regression test for the failure mode.
7. Run relevant checks and communicate the cause, fix, evidence, and any remaining uncertainty.
