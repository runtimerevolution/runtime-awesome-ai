---
name: dataset-aware-testing
description: Use this skill when automated tests depend on seeded, environment-backed, synthetic, or live shared data and assertions must remain stable as datasets change across environments.
---

# Dataset-Aware Testing

Use this skill when a test relies on records, users, accounts, projects, orders, bookings, schedules, files, or other data that may differ between environments or change over time. The folder name is retained for compatibility with existing project references; the workflow applies to any product, datastore, test framework, and dataset.

Read [references/dataset-stability.md](references/dataset-stability.md) first.

If the repository has matching automation, domain-rules, fixture, data-factory, or API-testing skills, use them when available. Discover those skills rather than requiring project-specific skill names.

## Workflow

1. Classify each important value as synthetic test data, deterministic seeded data, environment-backed identity/configuration, snapshot data, or live/shared dataset data.
2. Identify which assertions depend on that data and whether the dependency is required to prove the target behavior.
3. Prefer the narrowest assertion that proves the intended behavior without assuming the full contents, ordering, counts, names, or inventory of a changing dataset.
4. Separate stable application-shell checks from dataset-specific checks and place each in the repository's appropriate test scope.
5. Use factories, fixtures, API setup, database transactions, isolated tenants, or unique identifiers when the repository supports them.
6. Guard scenarios that require unavailable or non-guaranteed data with the repository's documented skip/mark/assumption mechanism and a clear reason.
7. Avoid turning smoke tests into dataset snapshots. Move deep data validation into focused contract, integration, or end-to-end coverage where it belongs.
8. Document any unavoidable live-data dependency, expected environment, role, cleanup, and failure interpretation.

## Rules

- Be explicit about whether a test depends on synthetic, seeded, environment-backed, or live shared data.
- Prefer durable signals such as behavior, state transitions, schema fields, permissions, or a record matching a controlled identifier over exact inventories.
- Treat optional sections, counts, groupings, display order, names, dates, and default selections as unsafe anchors unless the requirement guarantees them.
- If a test requires one specific record or identity, create or locate it through a documented fixture or setup path, or document the dependency clearly and move it to deeper coverage.
- Shared live data should be asserted sparingly and only when it directly proves the target behavior.
- Do not silently skip the central behavior under test. A guard is appropriate only when the missing data is an explicit environment prerequisite and the repository permits conditional tests.
- Keep state-mutating tests isolated, parallel-safe, and clear about cleanup or retained data.
- Avoid hardcoding real credentials, personal data, production identifiers, tenant names, or environment-specific secrets.
- Do not weaken an assertion solely to make unstable data pass; first determine whether the test, fixture, requirement, or environment is wrong.
- Report whether a failure indicates a product defect, data/setup problem, environment drift, permission issue, or an unsupported test assumption.
