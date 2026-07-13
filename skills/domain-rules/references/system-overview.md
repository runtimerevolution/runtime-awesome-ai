# System Overview and Cross-Domain Rules

Use this reference when a task crosses multiple domain areas or requires a shared model of actors, entities, navigation, visibility, integrations, or source-of-truth boundaries.

## Establish the model from project sources

- Identify the actors, services, interfaces, and environments involved.
- List only the entities and relationships that the repository documents or implements.
- Identify the UI, API, event, database, or external integration entry points for the behavior.
- Record which source defines intended behavior and which sources merely show current implementation or data.
- Separate public, authenticated, role-scoped, tenant-scoped, and environment-dependent visibility.
- Note state changes that cross domain boundaries, including side effects, synchronization, audit, or notification behavior.

## Use in testing or implementation

Build a minimal behavior map before changing code or writing tests. Trace each expected result to a source, then keep cross-domain assertions focused on the relationship or transition under test. Use narrower domain references for details instead of copying their contents into this overview.

## Uncertainty handling

Mark inferred relationships, undocumented actors, conflicting sources, and environment prerequisites as unknown or unresolved. Do not use a current screen, API payload, or database row as proof of a universal product rule without confirming its authority.
