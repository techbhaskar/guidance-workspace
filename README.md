# AVK engineering guidance

A configuration-only workspace for reusable AI-assisted software engineering guidance. It contains repository instructions, specialist agents, skills, and generic engineering documentation—no application code or application-specific business-domain assumptions.

## Contents

- `AGENTS.md` and `.github/copilot-instructions.md`: repository-wide baseline.
- `.github/instructions/`: conditional Angular, Java/Spring, database, security, and testing guidance.
- `.github/agents/`: specialist frontend, backend, database, architecture, review, and QA roles.
- `.agents/skills/`: repeatable specialist procedures.
- `docs/`: generic coding standards and definition of done.
- `scripts/install-guidance.ps1`: additive installer for adopting projects.

Technology-specific files are provided as options. Confirm the adopting application's stack and conventions; do not apply irrelevant guidance mechanically. Global Copilot settings are configured separately by each user or organization; cloning this workspace supplies repository-level guidance only.

## Adopt in an existing project

Run the installer from this workspace and pass the project directory:

```powershell
.\scripts\install-guidance.ps1 -Destination 'C:\path\to\your-project'
```

The installer copies only guidance/configuration files. It never overwrites an existing destination file: conflicts are reported and skipped. Review the copied files, then adapt `AGENTS.md`, Copilot instructions, and generic docs to the target project. The tool does not modify source code, build files, dependencies, CI workflows, or global user settings.

Preview the operations with:

```powershell
.\scripts\install-guidance.ps1 -Destination 'C:\path\to\your-project' -WhatIf
```

## Standalone use

Clone this repository to use or customize the guidance as its own workspace. To bring selected configuration into an application, use the installer rather than copying the whole workspace over the project.
