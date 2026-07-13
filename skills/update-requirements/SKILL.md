---
name: update-requirements
description: Use this skill when creating, filling, updating, completing, or maintaining a repository requirements or feature-specification file, including when test generation discovers an empty or placeholder-only requirements document.
---

# Update Requirements

Use this skill to gather evidence, identify gaps, and update a repository's requirements or feature-specification document. The workflow applies to any product, document location, template, domain, role model, and evidence source.

Read [references/requirements-workflow.md](references/requirements-workflow.md) first.

## Workflow

1. Discover the target requirements file, its neighboring documents, template, naming conventions, and repository documentation rules. Do not assume a fixed folder, page map, or heading set.
2. Read the current file and classify each section as complete, partial, placeholder-only, or unsupported by evidence. Preserve existing structure and unrelated content.
3. Cross-reference the repository's authoritative sources in their documented order: approved requirements, product specifications, onboarding or process docs, domain rules, API/schema contracts, implementation, tests, and observed behavior.
4. Identify which sections can be completed from existing evidence and which require screenshots, HTML/DOM, a live observation, an explicit user description, a product decision, or another source.
5. If a safe public or configured URL is available and live evidence is necessary, attempt the repository-approved fetch or inspection method before asking the user. Treat auth-gated, shell-only, stale, or empty responses as insufficient evidence.
6. Ask for all missing information in one clear message. Request the smallest useful artifacts, such as default and secondary-state screenshots, a flow walkthrough, HTML/DOM, expected edge-case behavior, or an explicit policy decision.
7. Once enough evidence is available, populate every applicable section using the existing template. Mark genuinely unresolved items with the repository's uncertainty marker, such as `(to be confirmed)`, rather than leaving blanks or inventing behavior.
8. Ground every assertion in a source or label its status as intended, observed, inferred, environment-dependent, or unresolved. Do not add or remove top-level sections without an explicit reason or repository convention.
9. Validate headings, links, tables, terminology, cross-references, evidence traceability, and remaining gaps. Report exactly what is still uncertain and what evidence would resolve it.

## Rules

- Do not invent field names, flows, permissions, roles, states, validation, layout, or edge-case behavior.
- Treat current UI output, a screenshot, a DOM capture, implementation, and requirements as different evidence types; do not silently present observed behavior as intended policy.
- Use repository-defined roles and entities. Do not require a fixed role set such as viewer, manager, and admin unless the project defines those roles.
- Preserve the existing template's top-level sections, headings, IDs, links, and naming conventions unless the task explicitly changes them.
- Write factual, operational, scannable content. Keep requirements separate from implementation notes when the repository distinguishes them.
- Ask all blocking questions together rather than prompting for one missing detail at a time.
- Never claim a live fetch or authenticated observation succeeded when it returned only a title, empty shell, redirect, or inaccessible content.
- Avoid including credentials, tokens, personal data, private URLs, or environment-specific secrets in the requirements file or evidence notes.
- Do not remove uncertainty markers merely to make the document look complete. Every remaining gap must identify the missing evidence or decision.

## Completion bar

A requirements update is complete when the target template is populated with evidence-backed content, applicable sections are non-empty, uncertainty is explicit, flows and states are reproducible, permissions use project-defined actors, and remaining gaps are listed with resolution steps.
