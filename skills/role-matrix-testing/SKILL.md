---
name: role-matrix-testing
description: Use this skill when creating or expanding tests across documented actors, roles, permission sets, or visibility scopes, especially for role-dependent access, actions, editability, and data visibility.
---

# Role Matrix Testing

Use this skill when test coverage depends on differences between actors or authorization contexts. The folder name is retained for compatibility with existing project references; the workflow applies to any product, role model, identity provider, test framework, and data scope.

Read [references/role-test-matrix.md](references/role-test-matrix.md) first.

If the behavior is domain-specific, pair this skill with the repository's domain-rules skill when available. If the task changes automation code, pair it with the repository's matching automation skill. Discover those skills rather than requiring project-specific names.

## Workflow

1. Identify the exact behavior under comparison: shell or load behavior, page or record visibility, action availability, editability, state transition, redirect, or error handling.
2. Identify the documented actor, role, permission set, ownership, tenant, group, or scope that changes the expected result. Do not assume that names such as admin, manager, or viewer exist or have universal meanings.
3. Read the authoritative requirements, policy, domain, API, and existing test or fixture sources. Record whether each expected outcome is intended behavior, observed behavior, or an environment prerequisite.
4. Separate role-independent assertions from role-dependent assertions before writing tests. Build the smallest matrix of actor/outcome pairs that directly proves the requested behavior.
5. Reuse the repository's authenticated-role context, fixture, factory, impersonation, or equivalent supported setup. Keep identities and credentials environment-backed and do not duplicate login logic.
6. Use comparable subject data across actors when possible, and make ownership, tenant, record state, and dataset prerequisites explicit. Guard only documented missing prerequisites through the repository's standard skip or assumption mechanism.
7. Prefer one behavior-focused test per meaningful role outcome. Keep test names and assertions explicit about the actor and expected capability without building a large branching test that hides failures.
8. Run focused coverage first, then the affected suite and required checks. Report missing role setup, data instability, and permission or product failures separately.

## Rules

- Treat role names as project-defined labels, not a universal hierarchy. Do not invent capabilities for admin, manager, viewer, or any other actor.
- Distinguish authentication, authorization, visibility, ownership, tenant scope, and record availability; a person may reach a page without seeing a record or having its actions.
- Do not mix shell assertions with permission assertions unless access itself is the behavior being tested.
- Prefer separate role-specific outcomes over one large matrix test with many conditional branches.
- Reuse the same controlled record and environment where comparability matters, while avoiding assertions about changing inventories, counts, names, or ordering unless guaranteed.
- Use an environment-backed skip only when credentials, role setup, or required fixture data is genuinely unavailable and the repository permits conditional coverage. Never silently skip the behavior under test.
- Keep smoke coverage limited to stable role-independent or critical permission checks; move broad role matrices to focused coverage.
- Assert the smallest durable evidence: page access, record visibility, control availability, readonly state, successful transition, redirect, or explicit denial.
- Do not obtain a role by weakening security, hardcoding credentials, or creating an undocumented alternate login flow.
- Keep role fixtures, test data, and cleanup safe for reruns and parallel execution.

## Default test categories

Use only categories supported by the product and repository:

- Shell or load behavior by actor
- Visibility or filtering by actor and scope
- Action availability by actor
- Readonly or editability behavior by actor
- State transition or approval capability by actor
- Redirect, denial, or access fallback by actor
