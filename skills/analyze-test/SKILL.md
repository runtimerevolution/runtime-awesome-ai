---
name: analyze-test
description: Analyze, explain, or inspect a specific automated test, test file, or test function in plain English. Trace its relevant project dependencies, setup, inputs, assertions, environment, and fragility across any language, framework, and test type.
---

# Analyze Test

Use this skill when a user wants to understand an automated test without reading the implementation themselves. Support unit, integration, API, UI, end-to-end, regression, contract, snapshot, performance, and acceptance tests in any language or framework.

Produce a complete but focused explanation of the test and the project code that materially affects its behavior. Do not modify the test or its dependencies unless the user separately asks for a change.

## Invocation examples

- `analyze tests/smoke/test_login_page.py`
- `explain what test_admin_profile_page_header_shows_expected_user_details does`
- `what does this test depend on?`
- `break down tests/e2e/test_checkout.ts for me`
- `I want to understand test_projects_content before changing it`
- `explain why this API test is flaky`

## Workflow

### 1. Locate and read the test

- Read the file the user identifies.
- If the user names a function, method, class, scenario, or test title instead of a file, search the repository with the appropriate text/file search tool and confirm the matching test.
- If several matches exist, ask which one to analyze rather than silently choosing.
- Identify the test boundary: the test case, suite, parameterization, hooks, fixtures, setup, teardown, and configuration that directly affect execution.

### 2. Understand the project context

Inspect only the project files needed to explain how the test runs:

- Test configuration and runner settings.
- Package or dependency manifests and project scripts.
- Repository guidance, CI workflows, and environment configuration when relevant.
- Shared setup files, fixtures, hooks, base classes, and test utilities.

Use the repository's language and framework terminology. Do not assume Python, JavaScript, Playwright, Selenium, pytest, Jest, or any other particular stack.

### 3. Trace relevant dependencies

Follow the test's project-local dependency chain far enough to explain its behavior:

- Imports, requires, modules, classes, page objects, API clients, factories, builders, and helpers.
- Fixtures supplied by parameters, annotations, hooks, dependency injection, setup methods, or test extensions.
- Authentication, authorization, roles, environment variables, storage, databases, services, queues, files, and external APIs.
- Locators, selectors, URLs, request paths, query parameters, payload builders, mock responses, snapshots, and expected values.
- Cleanup, teardown, retries, timeouts, polling, waits, parallelization, and test ordering.

For UI tests, trace page-object methods or helper functions back to their actual locators. For API or service tests, trace client methods to the endpoint, request data, and response checks. For unit tests, trace mocks, stubs, fixtures, and the production code called by the test.

Do not wander through `node_modules`, virtual environments, vendor directories, generated output, or the entire framework implementation. Explain external dependencies from their usage and project configuration; report any behavior that cannot be verified from the repository.

### 4. Produce the report

Write for someone who understands the product or feature but may not know how to code. Use plain English, concrete feature names, and the actual values or behaviors found in the repository. Keep code snippets to a minimum and show them only when a selector, URL, request, or assertion is important to the explanation.

## Report format

Use this structure:

### Test: `<test name>`

**File:** `<relative path to test file>`

**In one sentence:** `<what this test checks, written for a non-developer>`

---

### What it does, step by step

Number each action in execution order. Translate implementation into real-world meaning:

- A browser navigation becomes “Opens the sign-in page.”
- A page-object call becomes “Checks that the Profile page has finished loading.”
- An HTTP request becomes “Sends the order details to the checkout endpoint.”
- A fixture becomes “Starts the test with a prepared authenticated account.”
- A database setup call becomes “Creates an order in the test database before the scenario runs.”

Explain branches, loops, parameterized cases, retries, and cleanup when they affect the outcome. Do not reproduce the test source line by line.

---

### Files involved

List every project-local file that materially affects the test, with a one-line description:

| File | Role |
|---|---|
| `tests/example_test.ext` | The test case or suite |
| `tests/fixtures.ext` | Provides setup, data, or shared fixtures |
| `src/pages/example.ext` | Defines page interactions or application-facing helpers |
| `config/test-config.ext` | Controls runner, environment, or timeout behavior |

Include external services or packages separately when they are important, but do not pretend their internal source is part of the repository.

---

### Selectors, inputs, and external interactions

Use the parts that apply to the test type:

- For UI tests, list every role, text, label, CSS selector, XPath, URL pattern, or page-object locator and explain what it finds.
- For API tests, list endpoints, HTTP methods, headers, request fields, authentication, and response data used by the test.
- For unit or integration tests, list important function arguments, fixtures, mocks, stubs, database records, files, events, and service calls.
- For snapshot or contract tests, identify the compared artifact, schema, baseline, or serialized output.

Use a table when there are several items:

| Item | What it targets or supplies |
|---|---|
| `getByRole("button", name="Sign in")` | The sign-in button |
| `POST /orders` | Creates the order used by the scenario |
| `authenticated_user` fixture | Supplies the logged-in test identity |

If this section is not applicable, say so explicitly.

---

### What it asserts (what must be true for the test to pass)

List every explicit assertion and important implicit expectation in plain English:

- The response must return a successful status.
- The page URL must contain the expected route.
- The heading or status message must be visible.
- The created record must contain the expected values.
- The error must be rejected with the expected type or message.
- The snapshot or contract must match the approved baseline.

Distinguish what the test directly proves from what it merely assumes because of its setup.

---

### Authentication, permissions, and environment

State clearly:

- Whether the test uses an anonymous, authenticated, service, or simulated identity.
- Which role, permission set, tenant, account, or access scope is involved, if known.
- Where credentials, tokens, cookies, certificates, or storage state come from.
- Which environment, feature flags, services, databases, queues, files, or test data are required.
- Whether the test changes persistent or shared data.

If a detail cannot be established from the repository, say “unknown” and identify what would confirm it.

---

### Fragility warnings

Flag anything that could make the test fail for reasons unrelated to a real product or code defect. Consider:

- **Hardcoded content** - Exact text, names, IDs, dates, or messages that can change legitimately.
- **Selectors or paths** - CSS, XPath, role names, labels, URLs, endpoints, or internal method names likely to change during refactoring.
- **Data coupling** - Dependence on records, ordering, shared state, fixtures, seeded data, or environment-specific values.
- **Authentication and permissions** - Expired credentials, changed roles, missing access, login redirects, or unavailable secrets.
- **Timing and ordering** - Sleeps, fixed delays, race conditions, polling limits, eventual consistency, retries, parallel execution, or test order.
- **External dependencies** - Network services, third-party APIs, browsers, databases, queues, filesystem state, or clock/time-zone behavior.
- **Mock or fixture drift** - Test doubles that no longer match the real service or application behavior.
- **Destructive behavior** - Writes, deletes, notifications, payments, deployments, or other side effects.

If no meaningful fragility concerns are found, say so explicitly.

---

### Automated repair risk assessment

Assess how safe it would be for an automated test healer, selector fixer, codemod, or similar repair tool to change this test:

- **Low risk** - The test checks stable structure or deterministic behavior, and a small localized change is likely to be the correct repair.
- **Medium risk** - The test depends on dynamic data, timing, external services, or several related assertions; an automated repair could make the test pass for the wrong reason.
- **High risk** - The test performs writes, validates business rules, covers security or permissions, relies on specific records, or has complex branching; a human should review any automated change carefully.

Name the specific risk factors. If no automated repair tool is in use, frame this as a general auto-fix risk assessment rather than assuming a particular healer.

## Tone and style

- Explain the test as if speaking to someone who uses the product or service but has never written code.
- Use actual feature, page, endpoint, workflow, and business terms from the repository.
- If a step does something twice for two different inputs, say “It checks both X and Y.”
- Be specific: “checks that the order status changes to shipped” is better than “verifies the workflow.”
- Keep fragility and repair-risk sections honest; do not downplay real concerns.
