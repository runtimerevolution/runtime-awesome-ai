# Documentation Scope And Source Hierarchy

Use this hierarchy to decide what belongs in a document and which source supports a claim. Repository-specific rules override this baseline.

## Source priority

1. Explicit product requirements, approved specifications, acceptance criteria, or signed decisions for intended behavior.
2. Repository instructions, architecture decisions, API schemas, configuration, and documented operational rules.
3. Current implementation and UI/API behavior for observed behavior.
4. Automated tests, fixtures, and reports as evidence of covered or currently expected behavior.
5. Issue discussions, session notes, and user-provided context when higher-authority sources do not answer the question.

## Conflict handling

- Do not silently resolve contradictions between requirements and implementation.
- State whether a note describes intended behavior, current observed behavior, or an unresolved question.
- Link the source when the repository expects traceability.
- Ask for a decision before turning an inferred behavior into a requirement or acceptance criterion.

## Scope control

- Add only the behavior, workflow, rule, or evidence relevant to the document.
- Keep implementation details out of product requirements unless they are an explicit constraint.
- Keep environment-specific values and secrets out of shared documentation.
- Link to the canonical source instead of copying content that will drift.
- Update related indexes, navigation, or requirement links when the repository convention requires them.
