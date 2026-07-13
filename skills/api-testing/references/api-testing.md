# API Testing Reference

Use this reference when designing or reviewing an API test. Adapt every choice to the repository's client, framework, environment, and documented contract.

## Test categories

- **Health or availability:** Confirm that a service or endpoint is reachable and returns its documented success response. Keep assertions minimal.
- **Contract:** Confirm status, headers, schema, required fields, field types, and stable response semantics.
- **Authentication:** Confirm behavior for missing, invalid, expired, or valid credentials without exposing credential values.
- **Authorization:** Confirm role, scope, tenant, or permission boundaries with dedicated identities or fixtures.
- **Validation:** Confirm accepted and rejected inputs, error status, error shape, and useful validation details.
- **Business behavior:** Confirm state transitions, side effects, emitted events, or persisted data when API behavior itself is the boundary.
- **Integration:** Verify interaction with another service, database, queue, or external dependency when the repository defines the boundary and setup.

## Request client selection

Prefer the repository's existing API abstraction in this order:

1. A documented test request context or API client already used by neighboring tests.
2. The framework's native request support, such as Playwright's request context when Playwright is the project standard.
3. The project's normal HTTP library when no test-specific abstraction exists.

Do not introduce a second client solely for one test. Follow existing timeout, base URL, TLS, proxy, retry, and serialization configuration.

## Assertion order

1. Verify the request completed with the expected transport or status outcome.
2. Verify the response content type or schema when relevant.
3. Verify only stable fields that prove the behavior.
4. Verify side effects, state transitions, or emitted events when the requirement calls for them.
5. Verify cleanup or rollback for tests that mutate state.

Avoid asserting generated IDs, timestamps, response ordering, or complete payload snapshots unless the contract explicitly guarantees them.

## Authentication and data

- Obtain auth through repository fixtures, environment configuration, or approved setup scripts.
- Keep anonymous, authenticated, and role-specific tests separate so failures identify the access boundary.
- Use isolated, deterministic records and unique identifiers when tests create state.
- Clean up created records when the repository permits it, or document the retained test data and isolation strategy.
- Do not log authorization headers, cookies, tokens, request bodies containing secrets, or full sensitive responses.

## Failure interpretation

Distinguish among:

- Test assertion failure: the service responded but the documented expectation was wrong.
- Authentication or authorization failure: identity, token, role, or scope setup was rejected.
- Contract failure: status, schema, or response shape changed.
- Environment or network failure: service, DNS, VPN, database, queue, or dependency was unavailable.
- Test-data failure: setup or cleanup did not produce the required state.

Report the category and the smallest safe diagnostic detail needed to investigate.
