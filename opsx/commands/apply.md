---
name: "OPSX: Apply"
description: Implement tasks from an OpenSpec change (Experimental)
category: Workflow
tags: [workflow, artifacts, experimental]
---

Implement tasks from an OpenSpec change.

**Input**: Optionally specify a change name (e.g., `/opsx:apply add-auth`). If omitted, check if it can be inferred from conversation context. If vague or ambiguous you MUST prompt for available changes.

**Steps**

0. **Start token tracking**

   Only reset if this is the top-level apply invocation (not a fix cycle triggered by qa):
   ```bash
   [ -f /tmp/opsx-tokens/phases.log ] || bash scripts/opsx-tokens.sh reset
   bash scripts/opsx-tokens.sh start apply
   ```

1. **Select the change**

   If a name is provided, use it. Otherwise:
   - Infer from conversation context if the user mentioned a change
   - Auto-select if only one active change exists
   - If ambiguous, run `openspec list --json` to get available changes and use the **AskUserQuestion tool** to let the user select

   Always announce: "Using change: <name>" and how to override (e.g., `/opsx:apply <other>`).

2. **Check status to understand the schema**
   ```bash
   openspec status --change "<name>" --json
   ```
   Parse the JSON to understand:
   - `schemaName`: The workflow being used (e.g., "spec-driven-custom")

3. **Get apply instructions and read context files**

   ```bash
   openspec instructions apply --change "<name>" --json
   ```

   This returns `contextFiles`. Read **proposal and design upfront** before writing any code. Load specs on-demand only if you need to verify a specific requirement or acceptance scenario.

   **Handle states:**
   - If `state: "blocked"` (missing artifacts): show message, suggest running `/opsx:propose` first
   - Otherwise: proceed to implementation

4. **Load beads tasks for this change**

   ```bash
   bd search "<change-name>"
   ```

   This finds all issues tagged with `[openspec:<name>]` in their description. If none are found, report it and stop — propose is responsible for creating beads issues and did not complete step 5. Do not create issues here.

5. **Show current progress**

   Display:
   - Schema being used
   - Open vs closed beads issues for this change
   - List of remaining (open) issues

6. **Implement tasks (loop until done or blocked)**

   For each open beads issue (work through them in dependency order — use `bd ready` to find unblocked ones):
   - Announce: "Working on <id>: <title>"
   - Claim it: `bd update <id> --claim`
   - Make the code changes required
   - Keep changes minimal and focused
   - Close it: `bd close <id>`
   - Continue to next task

   **Pause if:**
   - Task is unclear → ask for clarification
   - Implementation reveals a design issue → suggest updating artifacts
   - Error or blocker encountered → report and wait for guidance
   - User interrupts

7. **On completion or pause, show status**

   Display:
   - Tasks completed this session (IDs + titles)
   - Overall progress: run `bd search "<change-name>"` to count open vs closed
   - If all done: close apply phase then invoke QA and design (see step 8)
   - If paused: close apply phase, report tokens, then explain why and wait for guidance

   **When pausing**, close the current apply phase:
   ```bash
   bash scripts/opsx-tokens.sh end apply && bash scripts/opsx-tokens.sh report
   ```

8. **Auto-QA on completion** *(only when all tasks are done, not on pause)*

   Close the apply implementation phase first:
   ```bash
   bash scripts/opsx-tokens.sh end apply
   ```

   **Run QA** (invoke, wait for it to complete, then continue in the same turn):
   ```
   /opsx:qa
   ```

   QA is the only mandatory post-apply step. `/opsx:design` is optional — only invoke it when explicitly requested or when the change touched significant UI surfaces that warrant a review.

   **After QA returns, immediately write the final summary** in the same response turn. Do not end your turn after the skill call. The token report **must appear in your text output** — the bash tool block is not visible to the user:

   ```bash
   bash scripts/opsx-tokens.sh report
   ```

   Paste the full table verbatim into the completion block below.

**Output During Implementation**

```
## Implementing: <change-name> (schema: <schema-name>)

Working on task 3/7: <task description>
[...implementation happening...]
✓ Task complete

Working on task 4/7: <task description>
[...implementation happening...]
✓ Task complete
```

**Output On Completion** *(written by the apply agent after QA returns — not by QA or design)*

```
## Implementation Complete

**Change:** <change-name>
**Schema:** <schema-name>
**Progress:** 7/7 tasks complete ✓

### Completed This Session
- [x] beads-id: Task 1
- [x] beads-id: Task 2
...

### QA
<one-line summary: e.g. "4/4 tests passed, 0 fix cycles">

### Token Usage
Phase                     Input  Cache Write   Cache Read   Output      Total
...full table pasted verbatim from `bash scripts/opsx-tokens.sh report`...

All tasks complete! You can archive this change with `/opsx:archive <change-name>`.
```

**Output On Pause (Issue Encountered)**

```
## Implementation Paused

**Change:** <change-name>
**Schema:** <schema-name>
**Progress:** 4/7 tasks complete

### Issue Encountered
<description of the issue>

**Options:**
1. <option 1>
2. <option 2>
3. Other approach

What would you like to do?
```

**Guardrails**
- Keep going through tasks until done or blocked
- Always read context files (proposal, specs, design) before starting
- Find tasks via `bd search "<change-name>"` — never assume a tasks.md file exists
- Claim each issue before starting it, close it immediately when done
- If task is ambiguous, pause and ask before implementing
- If implementation reveals issues, pause and suggest artifact updates
- Keep code changes minimal and scoped to each task
- Pause on errors, blockers, or unclear requirements - don't guess

**Fluid Workflow Integration**

This skill supports the "actions on a change" model:

- **Can be invoked anytime**: Before all artifacts are done (if tasks exist), after partial implementation, interleaved with other actions
- **Allows artifact updates**: If implementation reveals design issues, suggest updating artifacts - not phase-locked, work fluidly
