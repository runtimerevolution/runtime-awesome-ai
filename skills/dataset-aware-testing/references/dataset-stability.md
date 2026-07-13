# Dataset Stability Reference

Use this reference when deciding how much data a test should assume. Adapt the categories to the repository's data sources and test conventions.

## Data categories

- **Synthetic data:** Created specifically for the test. Usually the most reliable; give it unique identifiers and clean it up when appropriate.
- **Deterministic seeded data:** Loaded by a known fixture, migration, snapshot, or test environment. Stable only while the seed contract is maintained.
- **Environment-backed data:** Values come from configuration, a test account, a tenant, or environment variables. Validate the configuration without exposing secrets.
- **Live shared data:** Records created or changed by multiple users, jobs, tests, or environments. Treat as volatile and avoid broad inventory assertions.
- **External reference data:** Data supplied by a third-party service, clock, exchange rate, calendar, feature flag, or remote dependency. Pin, mock, or assert only its documented contract when possible.

## Assertion tiers

Choose the least volatile tier that proves the requirement:

1. **Stable behavior:** A request succeeds, a state changes, an error is returned, or a control becomes available.
2. **Stable identity:** A controlled test identifier, unique key, schema field, role, or permission is present.
3. **Bounded data:** A result contains a record matching a known predicate or satisfies a documented minimum/maximum.
4. **Exact dataset:** Full inventory, exact count, ordering, labels, or snapshot. Use only when the dataset itself is the contract.

Prefer tiers 1-3 for smoke and cross-environment tests. Reserve tier 4 for dedicated dataset, snapshot, contract, or controlled-seed coverage.

## Stability checklist

- Can the test create or request its own data instead of borrowing shared records?
- Is the data setup documented and isolated from parallel tests?
- Does the assertion prove behavior rather than incidental content?
- Are ordering, timestamps, generated IDs, localization, and timezone assumptions controlled?
- Is the required role, tenant, feature flag, or environment explicit?
- Does cleanup run after both passing and failing tests?
- If data is absent, should the test fail, skip with a reason, or report an environment problem?
- Would a legitimate new record or deleted record cause a false failure?

## Reporting data-dependent failures

Distinguish among:

- **Product failure:** Controlled data exists and the application returns the wrong behavior.
- **Setup failure:** The fixture, factory, seed, or cleanup did not create the required state.
- **Dataset drift:** Shared or seeded data changed outside the test's control.
- **Environment failure:** The data source, tenant, service, or permission is unavailable.
- **Test-design failure:** The test assumes a volatile value that is not part of the requirement.

Report the category and the safe evidence needed to investigate without exposing personal data or secrets.
