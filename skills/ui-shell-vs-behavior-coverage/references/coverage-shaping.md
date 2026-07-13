# UI Coverage Shaping Guide

Use this guide to keep UI tests focused and to choose evidence appropriate to the concern under test.

## Coverage matrix

| Concern | Proves | Typical evidence | Avoid as sole proof |
| --- | --- | --- | --- |
| Shell | Page or route is available and critical structure is intact | URL, title, landmark, stable heading, critical control | Full data inventory or business success |
| Interaction | An action causes the intended UI or application state change | State transition, feedback, navigation, request result | Control presence before the action |
| Permission | An actor's access, visibility, or action capability | Reachability, hidden/visible action, disabled/readonly state, denial response | Page load alone or role name alone |
| Domain outcome | The business result or durable consequence occurred | Persisted state, authoritative API result, stable confirmation, downstream effect | Toast, label, or button state alone |

Use the repository's terminology when it has more precise layers. One test may touch multiple surfaces, but its primary purpose and final assertion should be clear.

## Shape the test

Before editing, record:

- **Concern:** Shell, interaction, permission, or domain outcome.
- **Actor and context:** Identity, role, tenant, ownership, feature state, and environment.
- **Starting state:** The minimum controlled page, record, or application state.
- **Essential actions:** Only actions needed to reach the target result.
- **Expected evidence:** The smallest stable signal that proves the concern.
- **Failure boundary:** The category a failing assertion should identify.

Remove steps that only establish another concern. For example, keep shell checks focused on reachability and critical structure; put the action and durable result in a separate behavior or domain test when they can fail independently.

## Recommended shapes

### Shell test

1. Establish the supported access state.
2. Navigate to the target page or endpoint.
3. Assert a small set of stable shell markers.

Do not assert optional records, counts, ordering, or complete layout unless they are the shell contract.

### Interaction test

1. Establish a controlled starting state.
2. Perform the essential action.
3. Assert the immediate state change or contract result owned by the interaction.

Keep domain side effects out unless the interaction's purpose is to prove that side effect and the setup is stable.

### Permission test

1. Establish the documented actor and relevant data scope.
2. Reach the same target under comparable setup.
3. Assert access, visibility, action availability, editability, or denial explicitly.

Separate authentication failure, page access, record visibility, and action authorization when they can vary independently.

### Domain-outcome test

1. Establish controlled data and the documented actor or state.
2. Perform only the actions required for the business outcome.
3. Assert the durable state, authoritative response, or stable downstream effect.
4. Clean up or document retained state according to repository conventions.

Avoid using a shell marker as the final domain assertion. If the authoritative result is better verified through an API or lower-level check, pair or move coverage accordingly.

## Split signals

Split a test or move coverage when:

- a page can load while a permission assertion fails;
- an action can succeed while the final business result fails;
- role or dataset setup is optional for the shell but required for the behavior;
- a failure could equally indicate navigation, selector, authorization, data, or product logic;
- the test needs several independent outcomes or destructive operations.

Shared setup is acceptable when it remains explicit and does not make shell tests depend on business data or domain mutations.

## Failure classification

When a test fails, first identify the boundary:

- **Shell:** Route, application startup, rendering, or critical structure failed.
- **Interaction:** Action, event handling, navigation, or immediate state change failed.
- **Permission:** Actor, scope, visibility, or authorization expectation failed.
- **Setup/data:** Auth, fixture, dataset, environment, or cleanup was not as assumed.
- **Domain:** The application did not produce the documented business result.
- **Assertion:** The test used incidental UI evidence or mixed concerns.

Fix the failing boundary rather than adding waits, force actions, broader privileges, weaker assertions, or unrelated setup.
