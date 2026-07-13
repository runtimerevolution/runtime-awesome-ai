---
name: live-selector-discovery
description: Use this skill when adding or repairing UI tests that need live selector discovery because documented locators are incomplete, stale, ambiguous, or different from the rendered DOM.
---

# Live Selector Discovery

Use this skill when a UI page needs a live validation pass before committing test or page-object changes. The folder name is retained for compatibility with existing project references; the workflow applies to any product, environment, UI framework, test runner, and page-object system.

Read [references/discovery-workflow.md](references/discovery-workflow.md) first.

Then inspect only the page-specific documentation or reference that applies, if the repository provides one. Discover matching page references from the repository's automation skills, test docs, page objects, fixtures, or requirements instead of assuming fixed paths or page names.

## Workflow

1. Confirm the target environment, access requirements, safe test account, and whether the discovery pass may perform state-changing actions. Prefer a local or test environment and read-only inspection whenever possible.
2. Inspect existing tests, page objects, fixtures, requirements, and locator notes for the target page before creating new selectors. Reuse selectors already proven by committed tests when they still match the live DOM.
3. Run or create a temporary, narrowly scoped inspection test using the repository's existing runner. Capture only the current page evidence needed to choose selectors: URL, title, relevant text, headings, buttons, links, inputs, labels, roles, test IDs, and readonly or disabled state.
4. Redact credentials, tokens, personal data, secrets, and unnecessary live payloads from captured output. Do not commit raw inspection logs or screenshots containing sensitive information.
5. Compare the live evidence with the documented locators and classify each candidate as stable, environment-dependent, content-dependent, or provisional. Check whether the selector identifies the intended element uniquely and survives ordinary state changes.
6. Promote only the smallest stable selector set into page objects or committed tests. Follow the repository's locator priority, abstraction boundaries, naming, and assertion conventions.
7. Add durable shell or state assertions only when they prove the requested behavior. Do not turn discovery output or optional data sections into broad smoke coverage.
8. Remove temporary inspection code and unneeded artifacts, then run focused validation and review the final diff for accidental environment-specific or sensitive data.

## Rules

- Treat discovery tests as temporary authoring tools, not product-behavior coverage, unless the repository intentionally maintains them as opt-in diagnostics.
- Prefer accessible roles, labels, names, test IDs, stable attributes, and meaningful semantic scope before brittle CSS, generated classes, positional selectors, or incidental text.
- Treat placeholders, headings, table labels, counts, record names, and optional content as provisional until their stability and contract are confirmed.
- If a narrow semantic query is weak, use the most durable verified fallback available and document why it is safe.
- Do not use optional data sections, environment-specific groupings, current record inventories, or display ordering as general smoke anchors.
- Avoid force actions, arbitrary waits, and retries during discovery; diagnose overlays, loading state, permissions, and navigation explicitly.
- Do not mutate live or shared data merely to discover selectors. If interaction is necessary, use documented safe setup and cleanup, and report the dependency.
- Keep page-object changes limited to selectors and methods needed by the target behavior; do not refactor unrelated locators during discovery.

## Output expectation

A completed discovery pass should leave:

- page-object methods or direct assertions using live-validated selectors
- page reference notes or test documentation updated with selector status when useful
- a short record of the environment, evidence, and provisional selectors that were rejected
- no temporary inspection test or sensitive artifact left committed unless it is intentionally maintained as opt-in debug support
