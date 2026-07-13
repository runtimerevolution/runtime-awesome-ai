---
name: documentation-rules
description: Use this skill when creating or editing repository documentation, requirements, onboarding guides, Mermaid diagrams, manual test cases, or other structured QA documentation. Apply the repository's own Markdown, naming, source, and formatting conventions in any project.
---

# Documentation Rules

Use this skill for Markdown and structured QA documentation work. The folder name is retained for compatibility with existing project references; the workflow applies to any repository, product domain, documentation system, and Markdown-based artifact.

Read [references/rule-types.md](references/rule-types.md) first, then read the specific reference needed:

- Mermaid flowchart conventions: [references/mermaid.md](references/mermaid.md)
- Manual test case conventions: [references/manual-test-cases.md](references/manual-test-cases.md)
- Documentation scope and source hierarchy: [references/document-scope.md](references/document-scope.md)

## Workflow

1. Identify whether the task is product documentation, onboarding, requirements/specification, a Mermaid diagram, manual QA cases, release/operational guidance, or another documented artifact.
2. Inspect nearby files, repository instructions, naming conventions, templates, frontmatter, links, and generated-document rules before editing.
3. Read the relevant reference file and follow the existing document style instead of inventing a parallel format.
4. Identify the authoritative sources for every product behavior, requirement, state, role, or workflow being documented.
5. Write factual, operational content using the project's terminology. Mark uncertainty and conflicts instead of filling gaps from memory.
6. Preserve stable headings, anchors, links, diagram styles, tables, and one-file-per-feature conventions when the repository uses them.
7. Validate Markdown structure, links, Mermaid syntax, table formatting, filenames, and cross-references appropriate to the artifact.
8. Review the final diff for unrelated churn, generated files, secrets, and environment-specific identifiers before reporting completion.

## Guardrails

- Keep Markdown factual, concise, scannable, and operational.
- Do not introduce alternate flowchart, heading, table, or test-case styles when the repository already has a convention.
- Do not describe undocumented product behavior as fact. Cite or link the relevant source when the repository expects traceability.
- If sources disagree, record the conflict and ask whether the document should represent intended requirements or observed behavior.
- Prefer one file per feature or document type when the repository uses that structure; do not split or merge files solely from personal preference.
- Preserve user-provided details and unrelated documentation changes.
- Do not include credentials, tokens, personal data, private URLs, or environment-specific secrets.
