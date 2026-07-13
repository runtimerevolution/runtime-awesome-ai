---
name: e2e-flow-bootstrapping
description: Use this skill when turning placeholder, smoke, or lower-level coverage into a first reliable end-to-end flow, especially for multi-step user journeys with meaningful data, state transitions, or cross-boundary behavior.
---

# E2E Flow Bootstrapping

Use this skill when promoting a known behavior from smoke-level or lower-level coverage into a first real end-to-end test. The folder name is retained for compatibility with existing project references; the workflow applies to any product, test framework, UI, API, or data source.

Read [references/e2e-bootstrapping.md](references/e2e-bootstrapping.md) first.

If the repository has matching automation, domain-rules, dataset, fixture, API, or documentation skills, discover and pair them when available. Do not require project-specific companion skill names.

## Workflow

1. Start from a behavior that is already understood through a smoke test, lower-level test, documented requirement, or confirmed manual flow. If the behavior or success marker is unclear, investigate that first.
2. Define one end-to-end outcome in observable terms: actor, starting state, essential actions, final state, and evidence that the business behavior succeeded.
3. Inspect the repository's test structure, fixtures, page or service abstractions, selectors, data setup, environment configuration, and naming conventions before adding code.
4. Map every prerequisite and classify it as deterministic setup, environment-backed configuration, shared/live data, authentication, or an external dependency. Decide how each prerequisite will be created, located, isolated, or guarded.
5. Design the smallest flow that proves the outcome. Add only the selectors, page-object methods, helpers, fixtures, API calls, or setup utilities needed for that flow, following existing abstractions.
6. Add durable checkpoints at meaningful boundaries so failures distinguish setup, navigation, action, state transition, and final-result problems. Avoid arbitrary waits and assertions that merely repeat an action's built-in readiness checks.
7. Keep the test focused on one business outcome. Split independent outcomes, alternate roles, or unrelated cleanup behavior into separate tests or lower-level coverage.
8. Run the narrowest relevant validation, review the resulting artifacts and data impact, and report whether the flow is reliable enough to remain e2e or should stay at a lower coverage level.

## Guardrails

- Promote a flow only when its preconditions, success markers, and data dependencies are understood well enough to diagnose failures.
- Keep one end-to-end behavior per test whenever possible; do not make the first flow a catch-all integration script.
- Prefer repository-standard fixtures, factories, page objects, service clients, selectors, and cleanup mechanisms over new one-off abstractions.
- Prefer deterministic or isolated setup. Document unavoidable environment or shared-data dependencies and do not hide missing prerequisites with broad skips.
- Use durable user-visible or contract-level checkpoints between meaningful steps. Do not add sleeps, force actions, or retries just to suppress an unexplained failure.
- Keep selectors and helper methods at the appropriate abstraction boundary; do not expose implementation details in the test when the repository uses page or service objects.
- Keep state-mutating flows safe for reruns, parallel execution, cleanup, and failure recovery according to repository conventions.
- Do not hardcode credentials, tokens, personal data, production identifiers, private URLs, or environment-specific secrets.
- If the data setup is too unstable for a reliable first e2e flow, record the blocker and strengthen lower-level coverage or setup before promoting it.
- Do not weaken the final assertion to make an unstable flow pass. Classify whether the problem is product behavior, test code, setup, environment, permissions, or an unsupported assumption.

## Completion checklist

Before reporting the flow as bootstrapped, confirm:

- The requested behavior and one final outcome are explicit.
- Preconditions and data ownership are documented or automated.
- The test uses existing repository abstractions where they apply.
- Intermediate checkpoints and the final success marker are durable.
- Unrelated outcomes were not folded into the flow.
- The narrow validation result and any remaining environment dependency are reported.
