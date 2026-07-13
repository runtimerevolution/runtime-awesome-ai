---
name: automation
description: Use this skill when working on repository automation code, especially tests, page objects, fixtures, helpers, runner configuration, or test utilities for smoke, end-to-end, API, or integration coverage in Python, JavaScript, TypeScript, or another established project stack.
---

# Automation

Use this skill for repository automation code. The workflow applies to any product, repository, domain, environment, test runner, language, and framework, including Python, JavaScript, TypeScript, and Playwright-based suites.

Follow the repository's established automation stack instead of forcing Python, JavaScript, TypeScript, Playwright, or any other framework pattern onto it.

Read [references/repository-rules.md](references/repository-rules.md) before editing automation code.

For UI element details, locator status, and coverage notes, read only the relevant page-specific reference files when the repository provides them, commonly under a `references/pages/` directory. Treat those files as guidance and validate current behavior before relying on stale locators.

If the repository has matching domain-rules, selector-discovery, dataset, API-testing, helper-testing, or documentation skills, discover and pair them when available. Do not require project-specific companion skill names.

## Core rules

- Keep automation code in the repository's established language and framework. A Python suite stays Python; a JavaScript or TypeScript suite stays with its established package, module, and runner conventions.
- Do not mix Python, JavaScript, or TypeScript test logic merely because a browser configuration, package, or tool supports multiple languages.
- Reuse the existing structure, fixtures, configuration, abstractions, and naming conventions before creating new patterns.
- Separate smoke, end-to-end, API, helper, and fixture coverage according to the repository's existing boundaries.
- Keep credentials, tokens, personal data, private URLs, and environment-specific secrets out of source and test output.

## Workflow

1. Inspect repository instructions, test configuration, dependencies, fixtures, page objects, helpers, and nearby tests before editing.
2. Identify the correct coverage layer and the smallest behavior or contract to verify. Do not turn a unit, API, or smoke concern into a browser flow without a reason.
3. Read the applicable repository and page references. If a UI locator is undocumented or stale, use a safe live-selector discovery pass before committing new locators.
4. Reuse existing authentication, data, browser, page, request, and cleanup fixtures. Check environment configuration through the repository's supported path instead of reading secrets ad hoc.
5. Add or modify the smallest page-object method, helper, fixture, API check, or test needed for the behavior. Keep test logic at the correct abstraction boundary.
6. Use selectors proven in committed tests or validated against the live DOM. Prefer semantic or repository-standard locators and avoid optional data, generated classes, positional selectors, and brittle display text.
7. Keep assertions explicit and behavior-focused. Distinguish shell/load checks, dataset-dependent checks, permission boundaries, state transitions, and final outcomes.
8. Run the narrowest relevant test command first, then affected dependents or broader validation required by the repository. Report environment prerequisites and unresolved failures accurately.

## Test authoring rules

- Match the suite's browser API style, sync or async model, language version, module system, typing conventions, and fixture lifecycle.
- Name tests after the behavior or contract being verified, not the control or helper method being clicked.
- Prefer existing page objects, service clients, factories, fixtures, and helper modules. Add a new abstraction only when it has a clear reusable boundary.
- Use browser-backed execution only when the behavior requires rendering, navigation, interaction, browser state, or a real integration boundary.
- Use request-context or lower-level checks for behavior that does not require UI rendering, following the repository's API-testing conventions.
- Keep dataset-specific assertions narrow and explicit about their data source, role, environment, and stability.
- Do not add redundant waits before actions that already wait for their documented readiness conditions. Add explicit state assertions only when that state is the behavior under test.
- Test failure paths, permissions, validation, cleanup, and state transitions at the smallest appropriate level.
- Do not invent login flows, roles, routes, entities, or business rules. Read the relevant authoritative project source or report the missing evidence.

## Validation

Choose commands from the repository's documented runner and configuration. For Python, JavaScript, or TypeScript suites, begin with the focused target using the repository's supported interpreter, package script, task runner, or command, then run affected suites and required linting, typing, building, or other checks. Do not assume a language runtime, package manager, test directory, or environment is available without checking.

Before reporting completion, review the diff for unrelated churn, generated artifacts, traces, local state, credentials, and environment-specific identifiers.
