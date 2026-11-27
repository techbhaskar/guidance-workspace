---
applyTo: "**/*"
---

# Security instructions

Treat security as a requirement of every change. When requirements are uncertain, follow least privilege and fail closed rather than weakening a control.

## Threat boundaries

- Treat request data, path/query parameters, headers, uploaded files, environment values, database content, queues, and third-party responses as untrusted.
- Identify trust boundaries and authorization decisions before implementation. Validate data at system boundaries and preserve normalized values through internal layers.
- Enforce authentication and authorization on the server for every protected operation. Never rely on hidden fields, route guards, disabled UI controls, or client-side role checks as access control.
- Apply tenant, workspace, resource-owner, and operation-level checks before reading or modifying sensitive data.
- Use deny-by-default access control and least-privilege service identities. Keep authorization decisions close to the protected operation.

## Authentication and authorization

- Use established framework, identity-provider, and session mechanisms. Do not create custom authentication, password hashing, token parsing, or authorization schemes.
- Validate issuer, audience, signature, expiry, nonce, and other applicable claims according to framework defaults and the project's identity configuration.
- Protect session and token lifecycle: use secure cookie flags, appropriate expiry, rotation, revocation, and CSRF/XSRF defenses.
- Check object ownership and tenant scope on both reads and writes. Re-check authorization after redirects, mutations, or resolving an indirect identifier.
- Deny or minimize data in list, search, export, webhook, and bulk-operation endpoints.
- Fail securely on missing, malformed, expired, or ambiguous identity context.

## Injection and output safety

- Prevent SQL/NoSQL/LDAP/command injection with parameterized APIs, safe query builders, allowlists, and no shell construction from untrusted values.
- Never concatenate untrusted input into SQL, HTML, JavaScript, shell commands, templates, expressions, URLs, or redirect targets.
- Constrain upload types, sizes, extracted content, filenames, archive paths, and resource consumption.
- Reject or safely encode output according to context. Prefer framework escaping and maintained sanitization APIs; do not bind untrusted HTML.
- Apply redirect allowlists and validate callback, next, webhook, and external URLs before use.
- Prevent SSRF and unintended network access with protocol, host, port, DNS/IP, and egress controls appropriate to the deployment.

## Secrets and sensitive data

- Keep secrets out of source, configuration samples, logs, tests, fixtures, client bundles, URLs, and error responses.
- Use the project's approved secret-management mechanism or environment/identity-provider integration. Never hard-code credentials or fallback secrets.
- Do not log tokens, authorization headers, passwords, cookies, personal data, SQL parameter values, uploaded content, or full third-party payloads unless there is an explicit approved need.
- Minimize collected and retained data. Return only fields required by the API and ensure metadata-only or transient processing guarantees remain true.
- Redact data at boundaries and in telemetry. Define retention and deletion behavior before storing sensitive values.
- Use maintained libraries and framework safe defaults for cryptography, signing, encoding, and random values. Do not implement custom cryptography.

## Resource and supply-chain safety

- Bound request, file, queue, memory, CPU, concurrency, timeout, retry, and response sizes.
- Use allowlisted dependencies and established, maintained libraries. Review new dependencies for maintenance, compatibility, and transitive risk.
- Apply timeouts and bounded retries to outbound HTTP, database, identity, queue, and connector calls.
- Protect against replay, duplicate submission, and oversized or decompression-bomb payloads where relevant.
- Fail explicitly rather than hiding infrastructure or authorization failures behind generic success responses.

## Security verification

- Add security-relevant tests for authentication, authorization, tenant isolation, input validation, upload limits, output encoding, redirects, and sensitive-data handling.
- Test denied and cross-tenant resource access, malformed identity context, invalid uploads, and important trust-boundary failures.
- Review logs, errors, redirects, telemetry, and API response shapes for information disclosure.
- Do not weaken a control to make tests or builds pass. Escalate uncertainty and document unresolved deployment controls.
