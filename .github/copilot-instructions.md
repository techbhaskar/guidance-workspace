# Copilot instructions

Use `AGENTS.md` as the repository-wide baseline. Before changing code, inspect the relevant implementation and tests, then read the applicable path-specific instructions in `.github/instructions/`.

## Working principles

- Confirm the actual framework, database, versions, build configuration, and local conventions. Technology-specific guidance applies only when that technology is present.
- Prefer focused changes that solve the requested behavior; preserve existing APIs and compatibility unless a change is required.
- Validate untrusted input at system boundaries. Handle errors explicitly and protect secrets and sensitive data.
- Add focused tests for behavior changed or introduced. Run the relevant tests and checks and report exact outcomes and limitations.
- Keep architecture and business-domain documentation accurate to the adopting application. Do not assume the source project's domain applies.

## Completion

Use `docs/definition-of-done.md` as a checklist where it fits the adopting project. Summarize meaningful changes, verification results, and remaining gaps before handoff.
