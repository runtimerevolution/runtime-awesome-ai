---
name: ui-shell-vs-behavior-coverage
description: Use this skill when deciding whether a UI test should verify shell availability, interaction behavior, permissions, or a business outcome, especially when mixed concerns would make coverage brittle or hard to diagnose.
---

# UI Shell vs Behavior Coverage

Use this skill when a UI test is beginning to mix page availability, interaction steps, authorization checks, and domain outcomes. The folder name is retained for compatibility with existing project references; the workflow applies to any product, UI framework, test runner, role model, and application architecture.

Read [references/coverage-shaping.md](references/coverage-shaping.md) first.

If the task changes automation code, pair this skill with the repository's matching automation skill when available. Pair it with domain, role, dataset, selector, API, or helper-testing skills when those concerns are involved; discover them rather than requiring project-specific names.

## Workflow

1. Identify the intended concern: shell availability, interaction behavior, permission behavior, or business/domain outcome.
2. Read the relevant requirement, domain rule, role policy, API contract, fixture, and nearby test sources. Distinguish intended behavior from observed UI details.
3. Define the smallest observable result that proves that concern and identify the setup, actor, data, state, and boundary it requires.
4. Separate role-independent shell assertions from role, data, action, and domain assertions before writing or editing the test.
5. Keep each test centered on one concern and one meaningful outcome. Split assertions or move setup into the appropriate lower or deeper coverage layer when mixing concerns would obscure failures.
6. Use existing page objects, fixtures, selectors, service clients, and cleanup mechanisms. Avoid adding interaction steps solely to prove that the shell loaded.
7. Run focused validation and classify failures as shell, interaction, permission, data/setup, or domain-result problems before changing the test.

## Coverage definitions

- **Shell coverage:** Proves availability and key visible structure, such as route access, landmarks, critical labels, or essential controls.
- **Interaction coverage:** Proves that a user or client action changes UI or application state as intended.
- **Permission coverage:** Proves that an actor can, cannot, or can only partially perform an action or see data.
- **Domain-outcome coverage:** Proves the business result, state transition, or durable consequence—not merely that the UI rendered.

## Rules

- Prefer the smallest test shape that proves the intended concern clearly.
- Do not treat a visible page or enabled control as proof that the business operation succeeded.
- Do not mix shell assertions with permission or domain assertions unless that boundary is the behavior under test.
- Keep interaction steps necessary for the target behavior; avoid catch-all journeys with unrelated outcomes.
- Keep permission checks explicit about actor, scope, action, and expected denial or limitation.
- Use durable state, API, persistence, or user-visible evidence for domain outcomes rather than incidental text or control presence.
- Avoid optional data, unstable inventories, generated selectors, arbitrary waits, and broad retries that hide which concern failed.
- Keep setup, authentication, dataset requirements, and cleanup explicit. Do not weaken a domain assertion because the shell is easier to assert.
- If a failure would be hard to classify quickly, split the test or move a concern to the appropriate coverage layer.
