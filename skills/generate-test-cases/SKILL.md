---
name: generate-test-cases
description: Generate automated test cases grounded in a project's requirements, specifications, documented workflows, and existing test conventions. Use when the user asks to generate, write, or add test cases in any language, framework, or test type.
---

# Generate Test Cases

Use this skill whenever the user asks to generate, write, or add automated test cases. Support unit, integration, API, UI, end-to-end, regression, contract, snapshot, performance, and acceptance tests in any language or framework.

Ground every proposed test in the repository's available requirements and project conventions. Do not assume a particular requirements folder, application domain, programming language, test runner, browser automation library, or page-object pattern.

## Workflow

### 1. Identify the feature area and source material

Read the user's request for feature, workflow, role, data, and failure-mode keywords. Then locate the relevant project sources using the repository's structure and conventions:

- Requirements, specifications, acceptance criteria, user stories, or feature files.
- Documentation, design notes, API contracts, schemas, and business-rule references.
- Existing tests covering the same feature or neighboring behavior.
- Fixtures, factories, page objects, API clients, mocks, and test data builders.
- Test configuration, package scripts, CI commands, and contribution guidance.

Search likely directories such as `requirements/`, `docs/`, `spec/`, `features/`, `tests/`, and `test/`, but do not require those names. If the user provides an explicit file, read it first. If the request spans multiple areas, identify and read every relevant source.

Build a short source map before writing tests:

| Source | Why it is relevant |
|---|---|
| `<requirements or specification file>` | Defines the behavior and rules |
| `<existing test or fixture>` | Shows the repository's test style and setup |
| `<configuration or command file>` | Defines how the test runs |

### 2. Read and evaluate the requirements

Extract the facts that can become test scenarios:

- Features, page or service sections, user journeys, and workflows.
- Preconditions, data setup, actors, roles, permissions, and environment assumptions.
- Business rules, validations, state transitions, error handling, and observable outcomes.
- Boundary conditions, empty states, duplicate actions, invalid input, retries, and failure paths.
- Explicit non-functional expectations such as accessibility, performance, security, or compatibility.

If the relevant requirement source is missing, empty, or only a placeholder, stop before writing code. Tell the user which source is missing and what should be completed. Continue only if the user explicitly asks for a best-effort draft based on another source, clearly labeling assumptions.

### 3. Cross-reference domain and implementation rules

Look for installed skills, repository guidance, domain documentation, and existing implementation code relevant to the same area. Use a matching domain-specific skill when one exists, but do not assume a skill name or require a skill that is not installed.

Cross-reference requirements against:

- The actual product or service behavior visible in the implementation.
- Existing tests and fixtures to avoid duplicating coverage or using unsupported setup.
- Authentication, permission, tenancy, feature-flag, and environment rules.
- Existing page objects, API clients, selectors, schemas, factories, and helper methods.

If requirements and implementation disagree, report the conflict and ask whether the test should encode the requirement, document current behavior, or wait for clarification. Do not silently choose one.

### 4. Apply framework-specific actionability and reliability rules

Use the behavior of the repository's actual framework and version. Do not add waits, sleeps, retries, or readiness assertions merely because they sound safe.

For Playwright specifically:

- Actions such as `click`, `check`, `uncheck`, `tap`, `dblclick`, `hover`, `drag_to`, `fill`, `clear`, and `select_option` already perform relevant actionability checks according to the API and version in use.
- Do not put redundant `wait_for_*`, `to_be_visible`, or `to_be_enabled` calls immediately before an action when the action already waits for that condition.
- Add explicit assertions when the test verifies a business or user-visible state beyond action readiness, such as disabled state, readonly state, opacity, an overlay disappearing, a URL, a response, or persisted data.
- Prefer the repository's existing locator and page-object conventions. Use role, label, text, test-id, or other semantic locators before brittle CSS or XPath when the project supports them.

For other frameworks, apply their documented synchronization and assertion semantics and follow existing tests. Keep timing controls targeted and explain why each non-default wait, retry, or polling rule is needed.

### 5. Choose the project-native test design

Derive implementation choices from the repository:

- Use the project's language, test runner, assertion library, async model, and directory layout.
- Place the test where neighboring tests of the same type live.
- Name tests after the behavior or outcome being verified, not merely the UI element or implementation method.
- Reuse existing fixtures, factories, page objects, API clients, builders, and helpers.
- Create a new helper or page object only when no suitable one exists and the abstraction is justified.
- Use the narrowest reliable setup and clean up data or state created by the test.
- Keep tests independent unless the repository explicitly uses ordered scenarios.

### 6. Plan coverage before writing

Create a test-case matrix that maps each case to evidence from the requirements:

| Test case | Behavior covered | Preconditions/data | Expected result | Source |
|---|---|---|---|---|
| `<behavior-focused name>` | `<feature or rule>` | `<setup>` | `<observable outcome>` | `<file or section>` |

Prioritize cases appropriate to the feature:

- Happy path and primary user workflow.
- Validation and negative paths.
- Boundary and empty states.
- Permission, role, tenant, or feature-flag boundaries.
- State transitions and recovery behavior.
- Relevant integration, contract, accessibility, performance, or compatibility coverage.

Do not generate every theoretical combination. Explain omitted combinations when they could affect confidence or coverage.

### 7. Confirm before writing code

Unless the user explicitly said “just do it,” show the user:

1. The requirement, specification, and implementation files read.
2. The test framework, language, test location, and command selected.
3. The planned test cases with names and one-line descriptions.
4. Any assumptions, requirement conflicts, unavailable setup, or uncovered edge cases.

Ask for approval before creating or editing test code. If the user asked to write immediately, still state the plan and assumptions before making the edits, then proceed.

## Generated test quality checklist

Before handing off generated tests, verify:

- Each test maps to a requirement, rule, risk, or documented behavior.
- The test uses project-native setup and commands.
- Locators, API paths, assertions, fixtures, and data are grounded in repository evidence.
- No redundant waits or readiness assertions were added.
- Happy path, relevant edge cases, and permission boundaries are covered.
- Tests are independent and cleanup is documented or implemented where needed.
- No secrets, real credentials, or environment-specific values were introduced.
- The proposed command is runnable or the limitation is clearly stated.
- The test names describe behavior and the report contains no unresolved assumptions.
