# opsx

A set of Claude Code slash commands for spec-driven development with [OpenSpec](https://openspec.dev/) and [Beads](https://github.com/steveyegge/beads). Covers the full feature loop: propose → implement → test → design review → security audit → performance audit → archive.

## Contents

| Path | What it is |
|---|---|
| `commands/` | Claude Code slash commands (`/opsx:*`) |
| `openspec/schemas/spec-driven-custom/` | Custom OpenSpec schema (proposal → specs → design) |
| `scripts/opsx-tokens.sh` | Token usage tracker — measures cost per phase |
| `examples/settings.json` | Claude Code hooks template |

---

## Prerequisites

```bash
brew install beads     # bd — issue tracker
brew install openspec  # openspec — spec-driven workflow CLI
```

Both are available in Homebrew core. `beads` requires `dolt` as a dependency (installed automatically).

---

## Full install

Run from your project root:

```bash
git clone https://github.com/runtimerevolution/runtime-awesome-ai.git /tmp/runtime-awesome-ai
cd /your/project
bash /tmp/runtime-awesome-ai/opsx/install.sh
```

This copies:
- All 8 commands → `.claude/commands/opsx/`
- The `spec-driven-custom` schema → `openspec/schemas/spec-driven-custom/`
- The token tracking script → `scripts/opsx-tokens.sh`

### Selective install

Install only specific commands:

```bash
bash /tmp/runtime-awesome-ai/opsx/install.sh --commands cso,benchmark
bash /tmp/runtime-awesome-ai/opsx/install.sh --commands cso,benchmark --no-schema --no-tokens
```

Available command names: `apply`, `archive`, `benchmark`, `cso`, `design`, `explore`, `propose`, `qa`

Preview without writing anything:

```bash
bash /tmp/runtime-awesome-ai/opsx/install.sh --dry-run
bash /tmp/runtime-awesome-ai/opsx/install.sh --commands cso,benchmark --dry-run
```

---

## Post-install setup

### 1. Initialise OpenSpec

```bash
openspec init
```

This creates `openspec/` in your project. If you installed the schema, register it:

```bash
openspec schema import openspec/schemas/spec-driven-custom
```

### 2. Initialise Beads

```bash
bd init
```

Creates a local Dolt-backed issue store in `.beads/`.

### 3. Add Claude Code hooks

Merge the hooks from `examples/settings.json` into your `.claude/settings.json`. The hooks run `bd prime` on session start and before context compaction, which injects beads workflow context automatically.

If you don't have a `.claude/settings.json` yet, copy the example directly:

```bash
cp examples/settings.json .claude/settings.json
```

If you already have one, manually add the `hooks` block from the example.

### 4. Add CLAUDE.md instructions

Add this to your `CLAUDE.md` so the agent knows how to use beads and openspec:

```markdown
## Task Tracking

This project uses `bd` (beads) for issue tracking. Run `bd prime` for full workflow context.

- Use `bd` for ALL task tracking — do NOT use TodoWrite, TaskCreate, or markdown TODO lists
- Always use `--schema spec-driven-custom` when creating new openspec changes:
  `openspec new change "<name>" --schema spec-driven-custom`
- Tasks live exclusively in beads, not in a tasks.md file
```

---

## Commands

All commands are invoked as slash commands in Claude Code. None make code changes autonomously — they either implement tasks you've specified (`/opsx:apply`) or return reports you act on.

---

### `/opsx:propose <name>`

Creates a new change with all artifacts generated in one step.

```
/opsx:propose add-user-auth
/opsx:propose "add CSV export for contest results"
```

Generates `proposal.md`, `specs/`, and `design.md` under `openspec/changes/<name>/`. Creates beads issues for each implementation task. When done, run `/opsx:apply` to implement.

---

### `/opsx:apply [name]`

Implements tasks from an OpenSpec change by working through open beads issues.

```
/opsx:apply
/opsx:apply add-user-auth
```

Reads the change artifacts (proposal, specs, design), claims each beads issue, implements it, closes it. Auto-runs `/opsx:qa` on completion. Pauses and asks if it hits a blocker.

If no name is given, infers from context or prompts for selection.

---

### `/opsx:qa [--quick] [--exhaustive]`

Runs the Playwright test suite, scores results with a health rubric (A–F), and if tests fail, creates a fix change via openspec + beads, applies it, and re-tests. Max 3 fix cycles.

```
/opsx:qa
/opsx:qa --quick       # diff-aware: only tests touching changed files vs main
/opsx:qa --exhaustive  # full suite + accessibility hints + performance notes
```

**Health rubric weights:**

| Category | Weight |
|---|---|
| Functional correctness | 30% |
| Console errors | 20% |
| UX & interaction states | 15% |
| Accessibility | 15% |
| Links & navigation | 10% |
| Visual / layout | 10% |

---

### `/opsx:design [--diff] [--full]`

Audits all UI pages and components against a 10-category design checklist. Produces a scored report and files beads issues for actionable findings.

```
/opsx:design           # full audit (or diff-aware on feature branches)
/opsx:design --diff    # force diff-aware: only files changed vs master
/opsx:design --full    # force full audit even on a feature branch
```

**10 categories checked:**
1. Visual hierarchy & composition
2. Typography (body ≥ 16px, line-height ≥ 1.5)
3. Color & contrast (WCAG AA: 4.5:1 body, 3:1 large text)
4. Spacing & layout (consistent scale, `max-w-*` constraints)
5. Interaction states (hover, focus, disabled, loading for all interactive elements)
6. Responsive design (no fixed-width overflow)
7. Motion & animation (transitions ≤ 300ms)
8. Content & microcopy (error messages, empty states with actions)
9. AI slop detection (10 anti-patterns: gradients, generic layouts, placeholder-as-label, etc.)
10. Performance as design (image dimensions, no CLS)

**Scores:** Design Score (A–F) + AI Slop Score (A–F), independent.

Findings with confidence < 7/10 are suppressed. Run `/opsx:apply design-review-<date>` to implement findings.

---

### `/opsx:cso [--comprehensive] [--diff] [--owasp]`

Security audit. Read-only. Returns a scored report only — no code changes, no beads issues.

```
/opsx:cso                    # daily mode: confidence ≥ 8, zero noise
/opsx:cso --comprehensive    # confidence ≥ 2, flags TENTATIVE items
/opsx:cso --diff             # scope to files changed vs master only
/opsx:cso --owasp            # OWASP phases only (skip secrets + deps)
/opsx:cso --diff --comprehensive
```

**Five phases:**
1. Secrets archaeology (hardcoded keys, committed `.env` files)
2. API route auth coverage (every route file checked for auth middleware)
3. OWASP Top 10 — stack-relevant only (SQL injection, XSS, IDOR, sensitive data exposure)
4. LLM trust boundaries (prompt injection, unsanitised AI output)
5. Dependency CVEs (`npm audit --audit-level=high`)

**Security Score (A–F):**

| Grade | Criteria |
|---|---|
| A | No findings above threshold |
| B | 1–2 MEDIUM, no HIGH or CRITICAL |
| C | 1 HIGH or 3–5 MEDIUM |
| D | 2–3 HIGH or 1 CRITICAL |
| F | 2+ CRITICAL or 4+ HIGH |

Each finding includes: confidence score, exploit scenario, impact, recommended fix, VERIFIED/UNVERIFIED status, and variant locations.

To fix findings: `/opsx:propose security-fixes-<YYYY-MM-DD>`

---

### `/opsx:benchmark [--quick] [--diff] [--baseline] [--compare]`

Performance audit. Read-only. Returns a scored report only — no code changes, no beads issues.

```
/opsx:benchmark              # full report (build + bundle + budget check)
/opsx:benchmark --quick      # bundle size only, skip build (uses existing .next/)
/opsx:benchmark --diff       # scope to routes changed vs master
/opsx:benchmark --baseline   # save current metrics as baseline
/opsx:benchmark --compare    # compare current build against saved baseline
/opsx:benchmark --diff --compare
```

**Budget thresholds:**

| Metric | Budget |
|---|---|
| Total JS (First Load) | < 500 KB |
| Total CSS | < 100 KB |
| Largest single JS chunk | < 250 KB |

**Performance Score (A–F):**

| Grade | Criteria |
|---|---|
| A | All budgets passing, no regressions |
| B | 1–2 WARN, no FAIL |
| C | 1 FAIL or 3+ WARN |
| D | 2–3 FAIL or regression >25% |
| F | 3+ FAIL or regression >50% |

Regression thresholds (when using `--compare`): total JS >25% = REGRESSION, >10% = WARNING; CSS >50% = REGRESSION, >20% = WARNING.

To fix findings: `/opsx:propose perf-fixes-<YYYY-MM-DD>`

---

### `/opsx:explore`

Thinking-partner mode — explore ideas, investigate problems, clarify requirements before committing to a proposal.

```
/opsx:explore
```

No output artifacts. Use before `/opsx:propose` when the problem isn't well-defined yet.

---

### `/opsx:archive [name]`

Archives a completed change, syncs delta specs to main specs, and verifies all beads issues are closed.

```
/opsx:archive
/opsx:archive add-user-auth
```

Moves `openspec/changes/<name>/` to `openspec/changes/archive/YYYY-MM-DD-<name>/`. Warns if artifacts are incomplete or issues are still open — proceeds on confirmation.

---

## Token tracking

Every command tracks token usage per phase using `scripts/opsx-tokens.sh`. At the end of each command run, the full breakdown is printed as text output:

```
Phase                     Input  Cache Write   Cache Read   Output      Total
--------------------  ---------  -----------  -----------  -------  ---------
propose                 123,456    1,234,567    2,345,678   12,345  3,715,046
apply                    45,678      456,789    1,234,567    8,901  1,745,935
qa                       12,345      123,456      456,789    4,567    597,157
--------------------  ---------  -----------  -----------  -------  ---------
TOTAL                   181,479    1,814,812    4,037,034   25,813  6,058,138
```

The script derives the Claude session JSONL path from your current working directory, so it works in any project without configuration.

---

## Typical workflow

```
/opsx:propose add-auth          # describe what to build → artifacts + beads issues created
/opsx:apply                     # implement tasks → auto-runs /opsx:qa on completion
/opsx:design --diff             # review UI changes → beads issues for findings
/opsx:apply design-review-<date>  # fix design findings → auto-runs /opsx:qa
/opsx:archive add-auth          # close out the change
```

Run `/opsx:cso` and `/opsx:benchmark` independently whenever you want a security or performance snapshot. They feed into `/opsx:propose` if you want to fix findings.

---

## Schema: spec-driven-custom

The `spec-driven-custom` OpenSpec schema produces three artifacts:

| Artifact | File | Purpose |
|---|---|---|
| `proposal` | `proposal.md` | Why this change is needed (problem + scope) |
| `specs` | `specs/<capability>/spec.md` | What the system must do (requirements + scenarios) |
| `design` | `design.md` | How to implement it (decisions + trade-offs) |

Tasks live in beads (`bd`), not in a `tasks.md` file. The schema's `apply.requires` is set to `design`, meaning `/opsx:apply` won't start until all three artifacts exist.

To use the schema in a new change:

```bash
openspec new change "<name>" --schema spec-driven-custom
```
