# E2E Bootstrapping Guide

Use this guide to decide whether a behavior is ready for its first end-to-end flow and to keep the implementation small enough to diagnose.

## 1. Define the behavior contract

Write down:

- **Actor:** The user, service, role, or system initiating the flow.
- **Precondition:** The minimum state and configuration required before the first action.
- **Actions:** The essential user or service steps, in order.
- **Transition:** The important domain or system state change.
- **Outcome:** The durable, observable result that proves the behavior.
- **Boundaries:** One or two relevant invalid, permission, or data conditions only when they are part of this flow's purpose.

If any of these are unknown, keep investigating the requirement, implementation, fixture, or lower-level test before adding an e2e flow.

## 2. Make prerequisites explicit

Classify each dependency:

| Dependency | Preferred treatment |
| --- | --- |
| Deterministic test data | Create it through the repository's factory, fixture, seed, or API setup path |
| Environment-backed identity or configuration | Reuse the documented fixture/configuration and avoid embedding secrets |
| Shared or live data | Use a durable controlled identifier, document the dependency, or keep the test out of the e2e suite |
| External service | Use the repository's supported integration boundary, test double, or environment prerequisite |
| Authentication/session | Reuse existing auth setup and verify the authenticated marker before the business flow |
| Cleanup or state reset | Use established teardown and make reruns and failure recovery safe |

Do not proceed on the assumption that a currently visible record, default selection, count, role, or environment variable is guaranteed.

## 3. Choose checkpoints

Place checkpoints after meaningful boundaries such as:

1. The required starting context is available.
2. The flow reached the intended page, endpoint, or state.
3. The primary action was accepted and the expected transition occurred.
4. The final outcome is visible through a stable UI marker, response contract, persisted state, or other authoritative signal.

Use the smallest assertion that proves each boundary. Avoid checking every intermediate element and avoid assertions that only repeat readiness already guaranteed by the action itself.

## 4. Keep implementation scope narrow

Before adding a helper, check for an existing page object, service client, fixture, factory, selector convention, or setup utility. Add a new abstraction only when the flow needs behavior that does not already have an appropriate home.

Keep the test readable as a single behavior. Move unrelated role variants, error matrices, record inventories, and cross-feature outcomes into focused tests or lower-level coverage.

## 5. Classify failures

When the first run fails, determine which boundary failed:

- **Setup:** Required data, configuration, identity, or external dependency was not available.
- **Navigation or access:** The actor could not reach the expected context or had the wrong permission.
- **Action:** The control, request, or helper did not perform the intended operation.
- **Transition:** The system accepted the action but did not enter the documented state.
- **Outcome:** The final behavior is wrong or the assertion is anchored to a non-contractual signal.
- **Stability:** Timing, isolation, cleanup, shared data, or parallelism made an otherwise valid flow nondeterministic.

Fix the root category rather than adding arbitrary waits, force actions, retries, or weaker assertions.

## Promotion decision

Keep the behavior in lower-level or smoke coverage when the core outcome is not known, setup is not reproducible, or the final signal is not durable. Promote it to e2e when the actor, setup, essential actions, state transition, final outcome, and failure interpretation are clear.
