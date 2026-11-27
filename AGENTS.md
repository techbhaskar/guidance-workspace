# Repository guidance

This repository contains reusable AI-assisted engineering guidance. When adopting it in an application:

- Confirm the actual stack, versions, architecture, and project conventions before applying technology-specific guidance.
- Read relevant documentation and `.github/instructions/` files before changing code.
- Treat inputs and external data as untrusted; validate at boundaries and handle failures explicitly.
- Keep changes focused, preserve existing behavior, and avoid unnecessary dependencies or speculative abstractions.
- Add focused tests for changed behavior and run the narrowest relevant checks. Report exact outcomes and limitations.
- Preserve existing project configuration. Do not overwrite local instructions or application code when adopting this pack.

Technology-specific instructions, agents, and skills are conditional. Use only those relevant to the adopting project.
