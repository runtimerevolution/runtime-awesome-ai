# Smoke Test Boundaries

Use this reference to decide whether a check belongs in a fast smoke suite or a deeper test layer.

## What smoke should prove

Smoke coverage is a small operational signal that a critical interface or contract is available and usable enough for deeper validation. Suitable targets include:

- application, page, route, service, or endpoint availability;
- authentication or access handoff when it is a critical prerequisite;
- stable shell markers, landmarks, headings, or critical controls;
- a minimal navigation or handoff that proves the next boundary is reachable;
- a small API health or contract check with durable fields;
- a stable readonly or editability signal when that capability is itself critical.

The target must remain meaningful when optional records, sections, counts, names, and groupings change.

## Placement matrix

| Behavior | Smoke candidate | Usually deeper coverage |
| --- | --- | --- |
| Availability or shell/load | Critical route, service, or page opens with stable markers | Full content and layout verification |
| Identity or access | Critical login handoff, session reuse, or access boundary | Complete auth provider and account matrix |
| Navigation | One stable critical handoff | Long journeys with dependent state |
| Control state | One critical control exists or is readonly as documented | Complete field validation and edit matrix |
| API | Health, status, and a few stable contract fields | Large payloads, workflows, and data inventories |
| Business workflow | Only a very short, stable critical path | Multi-step, destructive, approval, or data-heavy flows |
| Dataset behavior | Durable presence or a controlled prerequisite | Counts, ordering, exact inventories, and live snapshots |
| Permissions | One critical denial or access check with stable setup | Broad role and scope matrix |

Use the repository's own layer names when they differ. A check may belong in a deeper smoke subset or critical-path suite when the repository explicitly supports that distinction.

## Design a smoke assertion

For each proposed check, record:

| Question | Decision |
| --- | --- |
| What critical failure does this detect? | A concrete regression, not a generic “page works” claim |
| What is the smallest stable signal? | One shell marker, control state, response field, or transition |
| What setup is required? | Deterministic fixture, auth state, environment, service, or data |
| Can setup mutate or drift? | If yes, isolate it, guard it explicitly, or move deeper |
| Can the failure be diagnosed quickly? | Identify boundary and next debugging step |
| Does it remain meaningful without optional data? | Keep only if the answer is yes or the prerequisite is guaranteed |

Prefer explicit final outcomes over broad page snapshots. Keep assertions close to the boundary they prove and do not use a smoke check to validate every downstream dependency.

## Stability guardrails

- Prefer semantic, repository-owned, or contract-backed selectors and fields.
- Keep live or shared dataset checks narrow and document the dependency.
- Avoid arbitrary waits, retries, force actions, and broad exception handling that conceal startup or product failures.
- Keep state changes idempotent or use isolated setup and cleanup.
- Make authentication, permissions, time zones, feature flags, external services, and environment prerequisites explicit.
- Use the repository's standard skip or assumption mechanism only for genuine missing prerequisites, with a reason visible in test results.

## When to move deeper

Move a check to e2e, integration, API, or helper coverage when it needs several dependent business outcomes, unstable or shared data, destructive actions, broad role variation, detailed validation, browser-only behavior that is not critical startup, or expensive external setup. Keep a smaller smoke signal for the same feature only when it independently proves critical availability or access.

## Review questions

Before committing smoke coverage, ask:

1. Is this a critical regression signal or incidental implementation detail?
2. Is the check fast and reliable in the environments where smoke runs?
3. Are the selectors, response fields, data, and permissions durable?
4. Will a failure identify a useful boundary rather than require a full investigation first?
5. Does deeper coverage own the complex workflow this smoke check intentionally omits?
