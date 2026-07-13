---
name: suggest-rule-updates
description: At the end of an implementation or debugging session, identify reusable lessons and propose concrete updates to the repository's instruction files, existing skills, requirements, or new skills so future work avoids repeating the same discoveries.
---

# Suggest Rule Updates

Use this skill as a closing review after an implementation, debugging, test, documentation, configuration, or repository-structure task. Look for lessons that are specific, recurring, evidence-backed, and useful to a future contributor or agent.

Do not modify instruction files, skills, requirements, or documentation automatically. Produce paste-ready suggestions and ask for explicit approval before applying any of them.

## Trigger

Run this skill when the user asks:

- “Anything to add to the rules or skills?”
- “Should we capture this?”
- “Update the skills.”
- “What should we document from this session?”

Also run it automatically as the closing step of any implementation session, unless the user explicitly asks to skip the review. This includes sessions involving:

- Writing or fixing test cases, page objects, helpers, services, or application code.
- Debugging a failing test, build, deployment, command, or integration.
- Discovering a UI pattern, framework behavior, tool quirk, or application behavior.
- Updating documentation, requirements, configuration, or CI workflows.
- Deciding where code belongs, including scope, fixtures, page objects, helpers, modules, or services.
- Identifying a gap in an existing rule, checklist, requirement, or skill.

Recognize these phrases as explicit requests to run the review: “anything to add to rules or skills?”, “should we capture this?”, “update the skills”, and “what should we document from this session?”.

## Workflow

### 1. Gather what happened

Review the conversation, files inspected, diffs, commands, test results, and decisions from this session. Look for:

- Bugs found and fixed, especially non-obvious root causes.
- Commands, configuration, framework behavior, or environment constraints that required discovery.
- Locators, API calls, selectors, fixtures, assertions, waits, or data setups that failed before a working approach was found.
- Decisions about code ownership, scope, test placement, helper boundaries, fixtures, page objects, services, or generated files.
- Requirements, documentation, CI, auth, security, or workflow gaps.
- Missing checklist items or unclear guidance in an existing instruction or skill.
- Reusable patterns that were invented, corrected, or validated.
- Assertions, fixtures, helpers, or workflows that were introduced or materially improved.

Do not copy secrets, tokens, personal data, private URLs, credentials, or environment-specific identifiers into a suggestion. Replace them with safe placeholders.

### 2. Inspect existing project knowledge

Before proposing an update, check the repository's current guidance and skills:

- `CLAUDE.md`, `AGENTS.md`, `CONTRIBUTING.md`, `README.md`, and other project instruction files.
- Nested instruction files that apply to the changed paths.
- `.claude/skills/`, `.agents/skills/`, or other repository skill locations.
- Requirements, architecture, testing, CI, security, and operational documentation.

Search for an existing rule or skill that already covers the lesson. Prefer extending the closest existing document over creating duplicate guidance. If the lesson is already captured, do not suggest restating it; suggest a correction only if the current rule is incomplete or contradicted by evidence.

### 3. Classify each finding

Assign each reusable lesson to the best destination:

| Bucket | Use when |
|---|---|
| **Project instruction rule** | A project-wide constraint, routing decision, safety rule, or command convention must apply broadly. Put it in the repository's applicable instruction file, such as `CLAUDE.md` or `AGENTS.md`. |
| **Existing skill update** | The lesson belongs squarely in an installed skill and fills a real gap, corrects an assumption, or improves its workflow. |
| **New skill** | The topic is coherent, reusable, and not covered elsewhere; it warrants a dedicated skill. |
| **Project documentation or requirements** | The lesson describes product behavior, a requirement, an architecture decision, or an operational procedure that should be shared with people as well as agents. |
| **Skip** | The lesson is a one-off implementation detail, already documented, too speculative, or unlikely to help future work. |

Choose the narrowest destination that gives the rule the right scope. Do not put a single-helper implementation detail in a global instruction file, and do not create a skill for a one-time fix.

### 4. Test the quality of each suggestion

Keep a suggestion only when a future contributor could make a wrong decision without it. Confirm that it is:

- Grounded in something that actually happened or was verified in this session.
- Specific enough to act on without reconstructing the whole conversation.
- General enough to recur beyond the exact file or test that exposed it.
- Not already stated verbatim in current project guidance.
- Safe to share without secrets or environment-specific sensitive data.
- Located in the smallest appropriate file or skill section.

Do not suggest generic best practices, vague reminders, stylistic preferences, or changes that only explain what existing code does. If no lesson meets this bar, report that no update is worth capturing.

### 5. Produce paste-ready suggestions

For each retained suggestion, use this format:

```text
## Suggestion <N> — <short title>

**Bucket:** <Project instruction rule | existing skill: <skill-name> | new skill: <proposed-name> | project documentation or requirements | skip>
**Evidence:** <The concrete session discovery, file, command, test result, or decision that supports this suggestion.>
**Why:** <One sentence explaining why a future contributor would benefit.>
**Proposed content:**
<Exact text or section ready to paste into the target file.>
```

Write the proposed content itself, not a description of what someone should write. Match the target file's existing tone, heading style, terminology, and markup. For an existing skill, name the section to update and provide replacement or insertion text. For a new skill, provide its intended frontmatter and a concise workflow outline.

Include a `Skip` item only when a noteworthy session detail was considered and explicitly rejected because it is not reusable; do not fill the report with trivial rejected items.

### 6. Ask before applying

After listing the suggestions, ask:

> Would you like me to apply any of these? I can update the files directly.

Apply changes only after explicit confirmation. Before editing, repeat which suggestions were approved and identify the files that will change. Preserve unrelated user changes, keep each edit scoped, and validate the updated instruction or skill after applying it.

## Quality bar

A good suggestion captures a discovery that would otherwise be repeated. It should help future authors writing tests, reviewing code, generating helpers, running commands, debugging failures, or navigating the repository.

Do not suggest:

- A rule already covered verbatim by an existing instruction or skill.
- Generic best practices with no evidence from this project or session.
- A one-file fix that will not recur.
- A restatement of what the code does; use comments for local explanation.
- Sensitive values, credentials, tokens, private URLs, or personal data.
- Automatic edits before the user approves them.
