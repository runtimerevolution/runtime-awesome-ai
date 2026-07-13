---
name: helper-testing
description: Use this skill when testing helper modules, fixture or adapter wrappers, and pure utility logic that should be verified at a small boundary without full UI or end-to-end coverage.
---

# Helper Testing

Use this skill when adding or maintaining tests for helper modules, fixture wrappers, adapters, parsers, validators, or utility code that does not need full UI or end-to-end execution. The folder name is retained for compatibility with existing project references; the workflow applies to any language, test framework, browser stack, and helper architecture.

Read [references/helper-testing.md](references/helper-testing.md) first.

If the repository has matching automation, fixture, API, dataset, or domain-rules skills, discover and pair them when available. Do not require project-specific companion skill names.

## Workflow

1. Identify the boundary under test: pure logic, a fixture or adapter wrapper, external-I/O coordination, or genuinely browser-backed helper behavior.
2. Read the helper's contract, callers, nearby tests, fixtures, and repository test conventions. Record inputs, outputs, side effects, dependency calls, cleanup, and expected failure behavior.
3. Keep the test at the smallest level that proves the behavior. Prefer direct unit-style execution for parsing, branching, formatting, validation, and transformations.
4. Isolate dependencies at the lookup or injection boundary using the repository's native mechanism: monkeypatching, mocks, stubs, fakes, dependency injection, temporary directories, or equivalent tools.
5. Use minimal fake payloads and controlled inputs that exercise one branch or contract at a time. Include important failure paths, malformed input, missing values, boundary values, and dependency errors when they are part of the helper's contract.
6. For fixture or wrapper logic, verify the wrapped function, dependency propagation, setup, teardown, and exception behavior explicitly when those are the behavior under test. Do not test an entire browser flow through a wrapper unless that wrapper genuinely owns browser behavior.
7. Use browser-backed or integration execution only when the helper's contract depends on browser state, rendering, network behavior, or another boundary that cannot be represented faithfully at a smaller level.
8. Run focused tests first, inspect failures for incorrect isolation or assumptions, then run broader validation appropriate to the repository.

## Guardrails

- Prefer unit-style helper tests over browser-backed or end-to-end tests for pure parsing, branching, validation, mapping, and formatting.
- Patch or replace dependencies where the helper looks them up or receives them, and restore isolation through the test framework's standard lifecycle.
- Keep fake payloads small, explicit, and relevant to the branch being exercised. Do not copy large production responses into unit tests without a contract reason.
- Test errors directly when the helper owns error translation, validation, cleanup, retries, or fallback behavior; do not rely only on an indirect integration failure.
- Avoid over-mocking the helper's own logic. Mock external effects and unstable dependencies while keeping the decision or transformation under test real.
- Use temporary files, directories, clocks, environment values, and network substitutes through the repository's cleanup-safe mechanisms.
- Keep fixture-wrapper tests focused on the wrapper contract; use the underlying function directly for pure behavior unless wrapper setup or teardown is the subject.
- Do not promote helper tests into UI or end-to-end integration tests unless the helper genuinely requires that boundary.
- Do not hardcode credentials, tokens, personal data, production identifiers, private URLs, or environment-specific secrets in fake inputs.
- Do not weaken assertions to accommodate an accidental dependency leak, shared state, or an overly broad mock. Fix the test boundary instead.

## Completion checklist

Before reporting helper coverage as complete, confirm:

- The smallest appropriate test boundary was chosen.
- Inputs, outputs, side effects, and failure behavior are explicit.
- External dependencies are isolated and restored safely.
- Fake data is minimal and branch-focused.
- Important error and boundary paths are covered where contractual.
- Browser or end-to-end execution is used only when the helper requires it.