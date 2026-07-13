# Documentation Rule Types

Classify the requested artifact before editing it. Use the repository's existing type names when they differ.

## Common types

- **Onboarding or overview:** Explains purpose, scope, terminology, architecture, entry points, and how a new contributor or tester starts.
- **Requirements or specification:** Describes expected behavior, actors, permissions, states, validations, edge cases, and acceptance criteria.
- **Manual QA case:** Gives a repeatable test objective, setup, steps, data, expected result, priority, and evidence fields.
- **Flow or architecture diagram:** Shows states, actors, decisions, dependencies, or sequence using the repository's diagram syntax and visual conventions.
- **Operational or release guidance:** Documents commands, environments, ownership, monitoring, rollback, or support procedures.
- **Reference or glossary:** Defines stable terms, schemas, APIs, configuration, or domain vocabulary.

## Selection rules

1. Prefer the closest existing document type and template.
2. Preserve required fields, headings, IDs, tags, links, and naming conventions.
3. Keep requirements separate from observed implementation notes when the repository distinguishes them.
4. Do not turn a one-off investigation into a permanent requirement without an authoritative decision.
5. Link related artifacts instead of duplicating long content across files.
