# Repository Automation Rules

Use this reference to adapt automation work to the repository instead of copying a fixed project layout or workflow.

## Establish the repository contract

Inspect, in the repository's documented order of authority:

- contributor instructions and local agent rules
- Language and framework dependencies, runner configuration, and supported runtimes
- Test configuration, markers, fixtures, projects, and collection rules
- existing tests, page objects, helpers, API clients, and data factories
- environment and authentication setup, without exposing secret values
- requirements, domain documentation, and API contracts when behavior is product-specific

Record the actual locations and conventions before adding files. Common paths such as `tests/smoke`, `tests/e2e`, `tests/api`, `pages`, `helpers`, `fixtures`, and `conftest.py` are examples, not requirements.

## Coverage boundaries

| Layer | Use for | Avoid |
| --- | --- | --- |
| Unit/helper | Pure parsing, mapping, validation, branching, and isolated wrappers | Launching a browser for logic that has no browser dependency |
| API/contract | Service availability, request/response contracts, and backend behavior | Recreating UI assertions or snapshotting unstable payloads |
| Smoke | Stable shell, navigation, access, and critical availability checks | Optional data inventories or deep business workflows |
| End-to-end | One meaningful user outcome across real application boundaries | Catch-all scripts with unrelated outcomes and unstable setup |
| Fixture/setup | Authentication, context, data, cleanup, and shared lifecycle | Hiding product assertions or swallowing setup failures |

Choose the smallest layer that proves the behavior and pair layers only when the boundary itself is relevant.

## Language and framework conventions

- Follow the existing language and framework API, sync or async model, fixture style, naming, imports, modules, typing, and formatting.
- Use the repository's supported runtime, package manager, dependency environment, and task commands. Python/pytest and JavaScript/TypeScript package-runner workflows are both valid when the repository establishes them.
- Reuse browser, context, page, request, authentication, data, and cleanup fixtures before adding new ones.
- Keep page objects responsible for reusable interaction and page-level state; keep business outcomes and test intent in tests.
- Use the repository's standard request context or client for API checks rather than inventing a second HTTP abstraction.
- Keep temporary inspection tests, traces, screenshots, reports, storage state, and generated outputs out of commits unless explicitly intended.

## Locator and action guidance

Prefer, in order supported by the repository:

1. Existing selectors proven by committed tests.
2. Accessible role, label, name, or semantic locators validated against the live DOM.
3. Repository-owned test IDs or stable data attributes.
4. Narrow, intentional text or body assertions for shell coverage when the DOM contract is weak.
5. Structural selectors only when the structure is stable, documented, and no safer locator exists.

Avoid generated class names, positional selectors, broad text matches, optional sections, live record inventories, and current display ordering. Use live discovery when documentation and rendered DOM disagree, and promote only the smallest stable selector set.

Playwright actions generally wait for their documented readiness conditions. Do not add arbitrary sleeps or redundant visibility/enabled checks before actions. Assert disabled, readonly, hidden, overlay, navigation, or final-state conditions only when they prove behavior beyond action readiness.

## Auth, data, and environment

- Reuse the repository's supported authentication fixture and storage-state path. Do not create ad hoc credentials or login flows.
- Keep authentication, authorization, dataset availability, and application defects as separate failure categories.
- Prefer deterministic fixtures, factories, unique identifiers, or documented seeded data. Treat shared live data, counts, names, ordering, and optional sections as unstable unless guaranteed.
- Make environment prerequisites, roles, tenants, time zones, external services, cleanup, and parallel-safety explicit.
- Never commit credentials, tokens, cookies, storage state, personal data, private URLs, or production identifiers.

## Completion review

Before reporting automation work complete, confirm:

- The selected coverage layer and repository location are justified.
- Existing fixtures and abstractions were reused where appropriate.
- Selectors and assertions are tied to durable behavior or contract evidence.
- Setup and cleanup are safe for reruns and the intended execution mode.
- Focused tests and required checks were run, or their blockers are stated.
- The diff contains no unrelated generated files, traces, secrets, or local environment state.
