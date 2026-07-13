---
name: api-testing
description: Use this skill when adding or maintaining API tests with Playwright request context or the repository's native HTTP test client, especially for health, contract, authentication, and lightweight backend smoke coverage.
---

# API Testing

Use this skill when a test should verify backend behavior through an API boundary instead of rendering or driving a user interface. The folder name is retained for compatibility with existing project references; the workflow is intended to adapt to any repository and API testing stack.

Read [references/api-testing.md](references/api-testing.md) first.

If the repository has matching automation, domain-rules, authentication, contract-testing, or API-client skills, use them when available. Discover those skills rather than requiring project-specific skill names.

## Workflow

1. Identify whether the test is checking service availability, schema/contract behavior, authentication, authorization, validation, or a multi-step business workflow.
2. Use the repository's established request context, API client, or test helper. Use Playwright `api_request_context` only when the project uses Playwright for API requests; do not build a second custom HTTP client unnecessarily.
3. Read the relevant endpoint documentation, schema, requirements, fixtures, auth setup, and neighboring tests before choosing assertions.
4. Keep health and API smoke coverage focused on small, durable assertions.
5. Separate endpoint availability checks from authentication, permission, data-validation, and business-workflow checks.
6. Assert the response status or equivalent outcome first, then the smallest stable response details needed to prove the behavior.
7. Use deterministic data and clean up state-changing requests according to the repository's conventions.
8. Run the narrowest relevant test command and report setup, auth, network, contract, and assertion failures separately.

## Rules

- Prefer API tests when the behavior does not require UI rendering, browser state, accessibility, or visual interaction.
- Keep API smoke checks small and contract-focused; place long dependent workflows in the repository's appropriate integration or end-to-end suite.
- Avoid snapshotting large response payloads when a few stable fields, schema checks, or contract assertions prove the behavior.
- Keep unauthenticated checks separate from authenticated and permission-sensitive checks.
- Reuse the project's authentication fixture, request context, headers, tokens, and environment configuration. Never hardcode secrets.
- Assert only documented or repository-established behavior. If requirements and endpoint behavior disagree, report the conflict instead of guessing.
- Prefer stable response fields and explicit error contracts over incidental ordering, generated IDs, timestamps, or internal implementation details.
- If a workflow needs many dependent API actions, special data setup, external services, or destructive mutations, place it outside lightweight API smoke coverage and explain the chosen scope.
- Do not make API tests depend on browser selectors, page objects, or UI timing unless the test explicitly spans both API and UI boundaries.
- Keep tests isolated, parallel-safe, and clear about data ownership, cleanup, retries, and eventual consistency.
