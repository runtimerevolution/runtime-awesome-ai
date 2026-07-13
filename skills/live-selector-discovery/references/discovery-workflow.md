# Live Selector Discovery Workflow

Use this guide to validate selectors against the rendered page while keeping discovery safe, focused, and separate from committed behavior coverage.

## Preflight

Before opening the target page, record:

- The environment and base URL, without copying private values into committed output.
- The target route, page state, role, tenant, or fixture needed to reach the page.
- Whether the pass is read-only or requires an interaction that creates, edits, deletes, submits, or sends data.
- The account, auth state, cleanup path, and approval required for any state-changing action.
- Existing page objects, fixtures, tests, requirements, and reference notes that may already define the selector contract.

Prefer a local, test, or explicitly approved staging environment. Stop and report the limitation if safe access or cleanup is not available.

## Inspection evidence

Use the repository's normal test or browser tooling to collect the smallest useful evidence. Depending on the framework, inspect:

- current URL and title
- relevant headings and landmark regions
- visible text near the target behavior
- buttons, links, inputs, labels, comboboxes, checkboxes, and readonly or disabled controls
- accessible names and roles
- stable test IDs, data attributes, or other documented hooks
- overlays, dialogs, loading indicators, and authenticated markers that affect reachability

Redact input values, cookies, authorization data, personal data, tokens, and unrelated response content. Prefer structured summaries over full DOM dumps.

## Selector assessment

For each candidate, record:

| Candidate | Evidence | Stability | Decision |
| --- | --- | --- | --- |
| Semantic role, label, or accessible name | Identifies the intended control or region | Usually durable when contract-backed | Prefer when unique and scoped |
| Test ID or documented stable attribute | Explicit automation hook | Durable when repository-owned | Prefer when the project standardizes it |
| Stable text | Contractual, unique visible text | Depends on copy and localization | Use only when text is intentional and stable |
| Structural or CSS selector | DOM relationship or class | Often implementation-dependent | Use only when the structure is the documented boundary |
| Position or generated class | Current order or generated styling | Brittle | Reject unless no safer contract exists and the dependency is explicit |

Validate uniqueness, relevant visibility, state, scope, and behavior across the page states the test will use. A selector that works once is evidence, not yet a reliable locator.

## Promote the smallest set

Commit only selectors needed to prove the requested behavior. Keep them at the repository's established page-object or helper boundary, and use names based on behavior or domain meaning rather than generated markup.

When a selector is provisional, leave it out of broad smoke coverage or mark the dependency clearly. Prefer adding a stable application hook through the normal product process when the DOM exposes no durable contract.

## Cleanup and handoff

Delete temporary inspection tests, local logs, screenshots, traces, and captured DOM files unless the repository explicitly maintains them as safe diagnostics. Verify that no sensitive or environment-specific values entered the diff.

Report the target page and environment, selectors promoted, selectors rejected and why, any data or auth prerequisite, and the focused validation run. Keep discovery evidence concise enough for the next maintainer to reproduce without needing the original raw capture.
