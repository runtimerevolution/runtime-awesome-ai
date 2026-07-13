---
name: smoke-test-design
description: Use this skill when deciding what fast, critical coverage belongs in smoke tests versus end-to-end, API, integration, or helper-level tests, especially for availability, shell integrity, critical controls, and low-friction behavioral checks.
---

# Smoke Test Design

Use this skill when shaping smoke coverage for pages, services, APIs, commands, or critical application flows. The folder name is retained for compatibility with existing project references; the workflow applies to any product, test framework, interface, environment, and repository test taxonomy.

Read [references/smoke-boundaries.md](references/smoke-boundaries.md) first.

If the task changes automation code, pair this skill with the repository's matching automation skill when available. If it depends on domain rules, auth, datasets, selectors, or API contracts, discover and pair the relevant skills instead of requiring project-specific names.

## Workflow

1. Inspect the repository's test layers, commands, markers, fixtures, environments, and existing smoke coverage before placing a new check.
2. Classify the behavior as availability or shell/load, identity or access, critical navigation, stable control presence, readonly/editability, API health/contract, or deeper business workflow.
3. Define one fast, meaningful outcome and the smallest durable signal that proves it. Separate role-, dataset-, and state-dependent expectations from universal shell checks.
4. Estimate setup cost, runtime, external dependencies, mutation risk, flakiness, and failure diagnosis. Push brittle multi-step flows, destructive actions, and heavy setup into deeper coverage.
5. Use stable fixtures, authentication, selectors, API contracts, and cleanup paths already supported by the repository. Guard only documented environment prerequisites.
6. Add a small number of strong assertions. Confirm that the check remains meaningful when optional data is absent or normal dataset contents change.
7. Run the focused smoke target and relevant validation, then review whether the check belongs in smoke or should move to e2e, API, integration, or helper coverage.

## Rules

- Smoke tests should prove critical availability, access, shell integrity, or a small stable contract—not the complete feature workflow.
- Keep smoke checks fast, deterministic, low-mutation, and diagnosable. Fail fast on genuine regressions rather than normal data drift.
- Avoid optional sections, changing counts, record inventories, display ordering, environment-specific groupings, and live-data assumptions unless the requirement guarantees them.
- Separate shell/load assertions from permission, dataset, state-transition, and deep business assertions unless the boundary itself is the smoke behavior.
- Keep permission-heavy, stateful, destructive, multi-step, or setup-intensive behavior in deeper coverage unless a stable critical-path smoke check is explicitly justified.
- Prefer a small number of strong, behavior-focused assertions over many incidental element checks.
- Do not weaken an assertion to hide a product regression or skip the central behavior because setup is inconvenient.
- Use repository-standard fixtures, markers, retries, cleanup, and environment guards. Do not invent broad skips or special smoke-only login flows.
- Keep smoke suites independent, safe to rerun, parallel-aware, and free of credentials, tokens, personal data, or generated artifacts.

## Placement decision

Place a check in smoke when its target is critical, its setup is reliable, its signal is durable, its runtime is low, and a failure is actionable. Place it in deeper coverage when it requires unstable data, multiple dependent outcomes, destructive state, broad role matrices, heavy external setup, or detailed business validation.
