# Helper Testing Guide

Use this guide to choose a test boundary and design focused coverage for helper logic.

## Classify the helper

| Helper type | Preferred test boundary | Main evidence |
| --- | --- | --- |
| Pure utility, parser, mapper, formatter, or validator | Direct unit-style call | Return value, raised error, or documented transformation |
| Fixture, context, or lifecycle wrapper | Direct wrapper test with controlled wrapped function | Setup, injected values, teardown, propagation, and cleanup |
| Adapter or external-I/O coordinator | Unit-style test with a fake or mocked dependency | Request shape, response handling, translation, retries, and failure behavior |
| File, environment, clock, or process helper | Unit-style test with temporary or injected resources | Boundary values, cleanup, and safe failure behavior |
| Browser-backed helper | Narrow integration test at the browser boundary | The browser state or behavior that cannot be represented by a fake |

Do not choose a larger test boundary merely because it is easier to invoke. A broader test can hide whether the helper itself, its setup, or an external service caused the result.

## Define the helper contract

Before writing tests, record:

- Required and optional inputs, including accepted shapes and boundary values.
- Return value, output structure, mutations, emitted events, or persisted effects.
- Dependencies the helper reads, calls, patches, or injects.
- Exceptions, error objects, status values, fallback behavior, and cleanup guarantees.
- Whether ordering, idempotency, retries, caching, or isolation is part of the contract.

Use nearby callers and existing tests to understand compatibility, but prefer the documented or implemented contract over assumptions from one call site.

## Isolate dependencies

Replace only the dependency that makes the test nondeterministic or expensive:

- Use the framework's patch, mock, stub, or fake mechanism at the point where the helper looks up the dependency.
- Inject a small fake when the helper already accepts a dependency.
- Use temporary directories, files, environment scopes, or clocks for resource boundaries.
- Restore patches and clean resources through standard test teardown, even when the test fails.
- Assert important calls and arguments when interaction is part of the helper's contract, but do not assert incidental call details.

Avoid mocking the function under test or returning a payload so broad that the test no longer proves the helper's branching or transformation logic.

## Build focused cases

Start with the smallest cases that establish the contract:

1. A representative valid input and expected result.
2. Each meaningful branch or state transition.
3. Missing, malformed, empty, or boundary input where behavior is defined.
4. A dependency failure, timeout, invalid response, or cleanup failure when the helper owns its handling.
5. Repeated invocation or isolation behavior when idempotency or state leakage matters.

Keep one reason for failure per test where practical. Prefer named inputs and clear expected outcomes over large parameter blobs with unclear intent.

## Fixture and wrapper boundaries

Test a wrapper through its wrapped function only when the wrapper's setup, injected context, teardown, exception propagation, or resource lifecycle is under test. Otherwise, call the underlying helper directly and avoid pulling unrelated fixtures into a unit test.

For browser or service fixtures, verify the narrow contract they own—such as creating a context, supplying configuration, or closing a resource—without re-testing every consumer flow.

## Failure interpretation

When a helper test fails, classify the cause before changing the assertion:

- **Contract mismatch:** The implementation no longer matches documented behavior.
- **Isolation leak:** Real network, browser, filesystem, clock, environment, or shared state entered the test.
- **Fixture defect:** Setup, teardown, injection, or fake data is incorrect.
- **Unsupported assumption:** The test asserts behavior not guaranteed by the helper's contract.
- **Missing coverage:** The branch or failure path has no clear test yet.

Fix the boundary or setup problem rather than adding a broad integration dependency or weakening the expected result.
