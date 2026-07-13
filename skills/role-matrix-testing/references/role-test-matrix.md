# Role Test Matrix Guide

Use this guide to design focused authorization and visibility tests without assuming a fixed role hierarchy.

## Define the matrix

Start with a behavior contract:

- **Subject:** The page, record, field, action, endpoint, or transition being tested.
- **Actors:** The documented roles, permission sets, memberships, or scopes that matter.
- **Context:** Tenant, ownership, record state, authentication state, feature flag, or dataset prerequisite.
- **Expected evidence:** The durable visible, API, state, redirect, or denial signal.
- **Boundary:** The permission or visibility difference the test must prove.

Represent only relevant combinations. A useful matrix is small and traceable:

| Actor or context | Access | Visibility | Action state | Expected outcome | Source |
| --- | --- | --- | --- | --- | --- |
| Documented actor A | allowed/denied/unknown | visible/hidden/filtered | enabled/disabled/absent | Observable result | Requirement or policy |
| Documented actor B | allowed/denied/unknown | visible/hidden/filtered | enabled/disabled/absent | Observable result | Requirement or policy |

Use `unknown` when the project has not defined a result. Do not turn missing documentation into a denial or permission grant.

## Separate behavior dimensions

Test these dimensions independently when they can vary:

1. **Authentication:** Can the identity establish a session?
2. **Page or endpoint access:** Can the actor reach the resource at all?
3. **Record visibility:** Can the actor discover or read the relevant data?
4. **Action availability:** Is the control, endpoint, or operation offered?
5. **Editability:** Can the actor change the record or field?
6. **Transition authority:** Can the actor approve, publish, cancel, assign, or otherwise change state?
7. **Scope:** Does ownership, group, tenant, or other context narrow the result?

Do not use a successful page load as proof of all later capabilities, and do not use a missing record as proof of a permission rule without checking data setup and scope.

## Test setup

Prefer the repository's existing role context or equivalent mechanism. A suitable setup should:

- select a documented actor without embedding secrets;
- establish the same relevant tenant, ownership, and record state for comparable cases;
- create or locate controlled data through a supported fixture, factory, API, or seed path;
- isolate mutable actions and clean up according to repository conventions;
- identify missing credentials or data as an explicit prerequisite rather than hiding it in a broad fixture.

If a role context does not exist, document the missing setup and use the repository's normal identity or authorization mechanism. Do not invent a new login flow merely to make the matrix run.

## Assertions and test shape

Use behavior-focused names that identify the actor and outcome, for example:

- an actor can view a documented record within its scope;
- an actor cannot access an action outside its permission set;
- an actor sees a field as readonly;
- an actor is redirected or receives the documented denial response.

Keep role-independent shell assertions in a shared or separate test. Keep role-specific assertions explicit and small. Prefer stable controls, attributes, response status, state transitions, or denial markers over exact page inventories and display order.

## Failure interpretation

Classify a failure before modifying the matrix:

- **Identity setup:** Wrong account, expired session, missing credential, or failed authentication.
- **Role mapping:** The actor was not assigned the documented permission set.
- **Scope or data setup:** Ownership, tenant, record state, or fixture data differs from the intended case.
- **Authorization defect:** The application offered or denied a capability incorrectly.
- **Visibility defect:** The actor could read or discover data outside or inside its documented scope incorrectly.
- **Assertion defect:** The test used an incidental UI signal instead of the contractual outcome.
- **Environment limitation:** The required role, data, service, or feature is not available in this environment.

Fix the correct boundary rather than adding broader privileges, weakening assertions, or skipping every role case.
