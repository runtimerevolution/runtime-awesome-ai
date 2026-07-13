---
name: domain-rules
description: Use this skill when a task depends on domain or business rules, roles, permissions, visibility, entity relationships, lifecycle, or state transitions, especially when translating project sources into correct test expectations or implementation constraints.
---

# Domain Rules

Use this skill when a request depends on how a product, service, or workflow is supposed to behave. The folder name is retained for compatibility with existing project references; the workflow applies to any product domain, datastore, role model, and automation or documentation task.

Read [references/rule-types.md](references/rule-types.md) first, then read only the domain reference that matches the task:

- People, identity, membership, and role mapping: [references/employees.md](references/employees.md)
- Projects, workspaces, clients, ownership, and linkage: [references/projects.md](references/projects.md)
- Reservations, scheduling, allocations, and booking lifecycles: [references/bookings.md](references/bookings.md)
- Leave, availability, unavailability, and absence lifecycles: [references/absences.md](references/absences.md)
- Cross-domain actors, visibility, navigation, and system model: [references/system-overview.md](references/system-overview.md)

These references are selection guides, not a substitute for the repository's actual requirements or implementation. Do not assume that a listed entity, role, or workflow exists in every project.

If the repository contains matching automation, documentation, API-testing, fixture, or dataset skills, discover and pair them when they are available. Do not require project-specific skill names or invent companion skills that are not installed.

## Workflow

1. Identify the domain area, entities, actors, permissions, states, relationships, and transitions relevant to the request.
2. Inspect the repository's source hierarchy before deciding what is true. Prefer its documented order of authority, such as approved requirements, product specifications, schemas or API contracts, implementation, and tests.
3. Read the matching reference file and the smallest set of authoritative project sources needed for the task. Follow links only when they are necessary to resolve a rule.
4. Classify each finding as an intended requirement, an observed implementation behavior, an environment or data prerequisite, or an unresolved conflict. Keep these categories separate.
5. Translate confirmed rules into concrete preconditions, actions, outcomes, role boundaries, visibility expectations, valid transitions, invalid transitions, and setup constraints.
6. Use the resulting constraints to guide tests, page objects, API checks, documentation, or implementation decisions. Preserve the repository's terminology and established patterns.
7. Summarize the applicable rules, sources, assumptions, unknowns, and conflicts before making a high-impact change. Ask for clarification when a conflict materially changes the expected behavior.

## Guardrails

- Use the repository's identified source of truth for domain data and behavior. Do not assume a particular ERP, database, API, UI, or framework is authoritative without evidence.
- Do not invent role names, permissions, visibility rules, lifecycle states, relationships, validation rules, or alternate workflows for convenience.
- Distinguish authentication from authorization, and distinguish role capabilities from data visibility and environment setup.
- Treat viewer, manager, admin, or equivalent roles as examples only; use them only when the project actually defines them.
- When a rule is marked obsolete, deprecated, or superseded in an authoritative project source, do not revive it unless the user explicitly asks for that historical behavior.
- Separate missing evidence from a negative rule. If the project does not document a capability, report it as unknown instead of concluding that it is forbidden.
- Avoid using live or shared data as proof of a business rule unless the data source is documented as authoritative and the assertion is stable enough for the task.
- Keep sensitive values, credentials, tokens, personal data, private URLs, and environment-specific identifiers out of generated tests and documentation.
- Read only the references and project files needed for the current domain area; do not load every domain file by default.

## Output checklist

For a domain-dependent task, provide or use a compact record of:

| Item | Record |
| --- | --- |
| Area | The domain area and entities involved |
| Source | The authoritative file, contract, schema, or implementation reference |
| Rule | The confirmed behavior, permission, state, or relationship |
| Implication | The resulting test expectation or implementation constraint |
| Unknowns | Missing evidence, conflicts, or environment prerequisites |

Do not present an inferred rule as confirmed behavior. If no authoritative source can be found, state that limitation and avoid making a product-specific assumption.
