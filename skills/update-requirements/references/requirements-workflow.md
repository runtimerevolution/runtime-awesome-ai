# Requirements Documentation Workflow

Use this reference to assess evidence, request missing information, and update requirements without turning assumptions into product rules.

## Find the document contract

Before editing, inspect:

- repository instructions and documentation rules;
- the target requirements or specification file and its template;
- sibling documents for the same feature, page, service, or workflow;
- onboarding, process, domain, API, schema, and terminology references;
- implementation and tests when they are accepted as observed-behavior evidence;
- existing links, IDs, frontmatter, tables, and generated-document conventions.

Use the repository's naming and source hierarchy. A path such as `01_Requirements/` or a file map from another project is only an example.

## Assess each section

| Section or topic | Common evidence | Typical gap |
| --- | --- | --- |
| Overview and scope | Approved product docs, feature brief, explicit user description | Product purpose or boundary decision |
| UI or interface structure | Live inspection, screenshot, HTML/DOM, stable implementation | Actual layout, states, labels, controls |
| Flows | Existing workflow docs, user walkthrough, recorded observation, tests | Missing action order or alternate state |
| Fields and contracts | API/schema docs, forms, implementation, explicit requirements | Types, requiredness, validation, defaults |
| Business rules | Approved domain or policy docs, explicit product decision | Rule source or conflict resolution |
| Permissions and visibility | Authorization policy, role matrix, observed access behavior | Actor definitions or scope boundaries |
| States and transitions | State model, API contract, workflow docs, observed transitions | Valid/invalid transitions and side effects |
| Edge cases | Requirements, defect history, explicit product decisions, controlled observation | Empty, no-result, error, boundary, and unsupported states |
| Out of scope | Feature scope, roadmap, explicit exclusions | Boundary decision |

For each section, record status as complete, partial, placeholder-only, unsupported, or conflicting. Do not use a current data sample as proof of a rule unless its authority is documented.

## Evidence handling

Label important statements using the repository's preferred traceability style, or keep an internal record with:

| Statement | Evidence | Status | Implication |
| --- | --- | --- | --- |
| Requirement or behavior | File, link, screenshot, DOM, test, or user description | Intended, observed, inferred, environment-dependent, or unresolved | How it should be documented or tested |

When sources disagree, preserve the conflict and ask whether the document should represent intended requirements, current observed behavior, or both. Do not resolve a material conflict from memory.

## Gather missing information

Ask one consolidated set of questions. Request specific artifacts:

- **Interface structure:** Default-state screenshot plus modal, dropdown, empty, filtered, or error-state screenshots; HTML/DOM when selectors or exact fields matter.
- **Flow:** Ordered steps, starting state, actor, inputs, success marker, side effects, and alternate outcomes.
- **Fields:** Field name, type, requiredness, default, validation, allowed values, and error behavior.
- **Permissions:** Defined actors, visible records/actions, editable fields, denied outcome, and scope or ownership context.
- **States:** Starting state, action, resulting state, invalid transition, approval, cancellation, and downstream effect.
- **Edge cases:** Empty, no-result, boundary, invalid, unavailable, timeout, and partial-data behavior.

If a public or configured live URL is available, use the approved browsing or inspection tool before asking for evidence. If authentication, a client-rendered app, network restrictions, or missing setup prevents reliable observation, say so and request screenshots, HTML/DOM, or a description. Never infer missing details from a minimal shell.

## Write and validate

Populate the existing sections in their current order. Use explicit uncertainty markers for unresolved items and include the evidence or source when traceability is expected. Then check:

- no required section is blank or contains only a placeholder;
- flow steps match the documented or observed sequence;
- field names and terminology match authoritative sources;
- permissions and states use project-defined actors and transitions;
- edge cases are concrete rather than generic;
- links, headings, tables, anchors, and Markdown structure remain valid;
- no secrets, private data, stale claims, or unrelated formatting churn were introduced.

Finish with a gap report listing each remaining uncertainty, its impact, and the exact evidence or decision needed to resolve it.
