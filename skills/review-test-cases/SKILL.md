---
name: review-test-cases
description: Review newly written or modified automated tests against the repository's documented requirements, framework behavior, conventions, reliability expectations, and security rules. Use for test-quality reviews in any language, framework, or test type.
---

# Review Test Cases

Use this skill to review newly written or modified automated tests before committing, merging, or opening a pull request. Support unit, integration, API, UI, end-to-end, regression, contract, snapshot, performance, and acceptance tests in any language or framework.

Review the repository that contains the tests. Do not import rules from another project. Repository documentation, configuration, existing tests, and explicit user requirements take precedence over the general guidance in this skill.

## Trigger

Use this skill when the user asks to:

- Review test cases, check test quality, or audit test files.
- Verify that tests follow project conventions before committing or merging.
- Identify anti-patterns, unreliable synchronization, weak assertions, poor test data, or rule violations.
- Review recent test changes or determine whether a test is ready for a pull request.

Examples include “review my tests,” “check this test file,” “audit the test cases,” “review the test changes,” and “does this test follow our patterns?”.

## Workflow

### 1. Identify the review scope

Determine the files to review in this order:

1. If the user names a file, function, class, test case, or directory, use that target and resolve any ambiguity.
2. If the user says “recent changes” or gives no target, inspect both staged and unstaged status and diffs, then include changed or untracked test files and their directly related helpers.
3. If the user names a feature area, search the repository's test, source, requirements, and documentation paths for matching files instead of assuming a filename pattern.

Include directly relevant fixtures, helpers, page objects, API clients, factories, configuration, and requirements. Do not review the entire dependency tree unless it materially affects the test.

### 2. Read the project context and files completely

Read every identified test file in full. Read the project-local files needed to understand its execution:

- Test runner and framework configuration.
- Fixtures, setup and teardown hooks, base classes, extensions, and shared helpers.
- Page objects, API clients, factories, mocks, schemas, and test-data builders used by the tests.
- Relevant requirements, specifications, acceptance criteria, feature files, API contracts, or domain rules.
- Package scripts, CI commands, contribution guidance, and directory conventions.

Do not skim the lines involved in a finding. Do not read third-party dependency internals unless the finding depends on their behavior; use project documentation and existing usage instead.

### 3. Establish repository-specific rules

Before judging a pattern, identify how this repository defines:

- Test names, locations, tags, markers, suites, and file naming.
- Assertions, synchronization, retries, timeouts, and parallel execution.
- Fixtures, authentication, test data, cleanup, mocking, and isolation.
- Browser locators or page objects, when the project tests a UI.
- API clients, schemas, contracts, snapshots, or performance thresholds, when applicable.
- Required checks, coverage expectations, lint rules, and skip policies.

If a repository rule conflicts with a generic recommendation, follow the repository rule and explain the evidence. If no rule exists, label a recommendation as a WARN or suggestion rather than inventing a failure.

### 4. Run all review categories

Review every category in the checklist below. Do not stop after finding a few issues. Report every evidence-backed FAIL and WARN, every meaningful positive, and every actionable suggestion.

For each finding, record:

- Category.
- Severity: `FAIL` for a documented rule violation or a defect that makes the test misleading/unreliable; `WARN` for a maintainability, style, or risk issue that does not necessarily block merging.
- File path and line number or range.
- Concrete evidence from the code or project documentation.
- A concise recommendation when a fix is clear.

Do not report issues based on what code might be doing, what a pattern usually implies, or what another project prefers. If the evidence is incomplete, say what is unknown instead of guessing.

## Review report

Use this structure and tables:

```md
## Review: <file or feature>

### Scope and sources

| Item | Details |
|---|---|
| Files reviewed | `<paths>` |
| Requirements/context read | `<paths or none found>` |
| Framework and conventions | `<detected project rules>` |

### What these tests do

| Test | What it verifies |
|---|---|
| `<test name>` | `<plain-English behavior or outcome>` |

### Issues

| Severity | Category | File:Line | Problem | Evidence/recommendation |
|---|---|---|---|---|
| `FAIL` | `<category>` | `<path:line>` | `<concrete issue>` | `<what the code or docs show and how to improve it>` |

### Positives

| Category | File:Line or scope | Why it is good |
|---|---|---|
| `<category>` | `<path or all reviewed>` | `<demonstrable strength>` |

### Suggestions

| # | File:Line | Suggestion |
|---|---|---|
| 1 | `<path:line>` | `<actionable non-blocking improvement>` |

### Coverage and decision

<Summarize which requirements and risk areas are covered, what is not covered,
and whether the tests are ready, need changes, or need clarification.>
```

Omit the Issues, Positives, or Suggestions section only when it genuinely has no entries. State that all review categories were assessed even when a section is omitted.

## Checklist reference

### 1. Interaction and locator quality

Apply this category only when the test interacts with a browser, UI, CLI, or other user-facing surface.

- Prefer the repository's most stable semantic mechanism: accessible role/name, label, test identifier, stable API contract, domain object, or documented selector, according to the project.
- Flag XPath, long CSS chains, obfuscated generated classes, arbitrary positional selectors, and layout-based selectors when a stable project-supported alternative exists.
- Treat `.first`, `.last`, `.nth`, index-based rows, coordinates, and hardcoded visible text as WARNs unless position or text is the only documented distinguisher.
- For page objects or UI helpers, trace locators through the abstraction to the actual target and review the resulting selector, not just the method name.
- For API or service tests, apply the equivalent check to endpoints, request paths, schema fields, IDs, and response selection: flag brittle implementation details when a stable contract exists.

Do not apply browser locator rules to unit tests, pure service tests, or other tests without a user-facing interaction.

### 2. Actionability and synchronization

Use the detected framework's actual semantics and version:

- Flag fixed sleeps, arbitrary timeouts, unconditional polling, and redundant waits before actions when the framework already provides readiness checks.
- Flag readiness assertions that do not represent a test outcome, such as a generic “page loaded” check inserted only to let the system settle.
- Preserve explicit assertions that verify a business state, visual state, response, URL, disabled/readonly state, overlay dismissal, or other outcome beyond action readiness.
- Flag forced actions, disabled safety checks, swallowed timeouts, or unbounded retries unless the repository documents why they are intentional.
- For Playwright, remember that common actions perform actionability checks; do not flag an explicit assertion when it is the behavior being tested.
- For API, queue, database, or asynchronous service tests, review polling and eventual-consistency handling against the repository's documented contract.

### 3. Anti-patterns and determinism

Flag patterns that make a test slow, flaky, misleading, or difficult to diagnose:

- Real sleeps or arbitrary delays instead of a meaningful condition.
- Debug pauses, interactive breakpoints, or local-only behavior left in CI tests.
- Hidden test ordering, shared mutable state, cross-test dependencies, or leaked data.
- Logic that changes the behavior under test, hides failures, or embeds complex branching inside assertions.
- Hardcoded environment, tenant, organization, record, date, timezone, or URL values when the repository provides fixtures or configuration.
- Network, filesystem, clock, randomness, external-service, or browser dependencies without the project-required isolation or controls.
- Forced actions, broad exception swallowing, retries that conceal failures, or skipped tests without an explicit reason.

Only mark a pattern FAIL when the repository's rules or the code's behavior establish that it is a real problem; otherwise use WARN or a suggestion.

### 4. Test naming and intent

- Test names should describe the behavior, condition, or outcome being verified using the repository's naming syntax.
- FAIL names that describe only an implementation action when the test claims to verify a behavior, such as `click_submit_button` or `open_dialog`.
- WARN vague names such as `test_works`, `test_page`, or `test_flow` when they do not identify the expected outcome.
- Confirm parameterized, data-driven, BDD, and table-based tests still communicate their scenario and expected result.

### 5. Abstraction, fixtures, and helpers

Apply the relevant parts to the repository's architecture:

- If the project uses page objects, screen objects, API clients, service helpers, or domain fixtures, flag duplicated low-level interaction code when it should be encapsulated according to project conventions.
- Do not require page objects in projects that do not use them.
- Flag public raw locators, stale element handles, duplicated request construction, or helper methods that expose unstable implementation details when repository conventions prohibit them.
- Confirm fixtures, dependency injection, setup hooks, and test extensions are used instead of duplicating expensive or sensitive setup.
- Review helper names and responsibilities; flag abstractions that hide assertions, side effects, or unrelated setup.

### 6. Assertion quality

- Every test should have a meaningful assertion, returned result, snapshot comparison, contract check, metric threshold, or other explicit pass/fail outcome appropriate to its type.
- Flag tests that only perform actions without verifying the result.
- Flag assertions that check an incidental implementation detail instead of the behavior named by the test.
- Flag weak assertions such as truthiness, broad status-only checks, unscoped text checks, or checking that an action was invoked without checking its outcome when stronger evidence is available.
- Verify that negative assertions, error types, response bodies, persisted data, emitted events, and cleanup outcomes are checked where the requirement requires them.
- Apply framework-native assertion and timeout rules; do not impose one assertion library on another.

### 7. Data, authentication, and isolation

- Confirm that test data is deterministic, appropriately scoped, and cleaned up when it mutates state.
- Review fixture scope, parallel safety, transaction boundaries, unique identifiers, and state reset according to the framework and repository.
- Flag manual credential or browser-context creation when the repository provides an approved authentication fixture or setup path.
- Check role, permission, tenant, feature-flag, and environment boundaries against requirements.
- Flag real secrets, personal data, production identifiers, destructive side effects, or shared accounts without documented protection.
- Confirm that skipped tests, special environment requirements, and unavailable external services have explicit reasons.

### 8. Test type, scope, and placement

Use the repository's directory and tagging conventions. Check that:

- Unit tests do not require unnecessary external systems.
- Integration and contract tests use the intended service boundary.
- UI or end-to-end tests cover workflows rather than duplicating every unit-level detail.
- Smoke or health checks remain fast and non-destructive when the project defines them that way.
- State-mutating tests are not placed in read-only, smoke, or parallel-only suites unless the repository explicitly permits it.
- Test files, markers, tags, and commands match the intended CI job and execution scope.

Do not infer directory meaning from names alone; confirm it in project documentation or neighboring tests.

### 9. Requirements and traceability

Read the relevant requirements, specification, acceptance criteria, feature file, API contract, or issue description when available.

- WARN when a test asserts behavior that has no traceable source and the repository expects requirements-backed coverage.
- WARN when a documented rule, permission boundary, error path, or state transition is missing from the test coverage.
- Flag stale test-case IDs, issue references, or requirement links when they do not match the reviewed behavior.
- Do not flag additional useful coverage merely because it is not in a requirements file if the repository permits exploratory or regression tests; describe the traceability limitation instead.
- If requirements and implementation conflict, report the conflict rather than declaring the test wrong without evidence.

### 10. Code hygiene, maintainability, and safety

Review the language and repository's static rules for:

- Unused imports, variables, parameters, fixtures, mocks, or setup.
- Debug output, commented-out code, dead branches, temporary flags, and unexplained TODOs.
- Missing skip reasons, missing documentation required by the project, or inconsistent formatting.
- Duplicated test data and repeated setup that should use an established helper.
- Embedded secrets, tokens, private URLs, personal data, or environment-specific identifiers.
- Large snapshots, screenshots, logs, reports, generated files, or artifacts that are not intentionally part of the change.

Use the repository's linter, formatter, type checker, and secret-scan conventions when available. Do not report formatting preferences as FAILs without project evidence.

## Evidence and fix policy

Every issue must be traceable to a line in the reviewed code, a relevant project file, or a documented requirement. Include the exact path and line number. Do not invent positives or report hypothetical failures as actual findings.

After the report, ask:

> Found X failure(s) and Y warning(s). Would you like me to fix them automatically?

Do not modify test files, helpers, requirements, or configuration before explicit user approval. If the user approves fixes, make the smallest scoped changes, preserve unrelated work, rerun the affected checks, and report any remaining findings.
