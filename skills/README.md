# skills

Standalone Claude Code slash commands. Each file is a self-contained skill — drop any of them into your project's `.claude/commands/` directory and invoke it with its slash command. No additional tooling required.

These are the report-only counterparts to the [opsx](../opsx/GUIDE.md) workflow commands. They carry no dependency on beads, openspec, or the token tracking script.

## Available skills

| File | Command | What it does |
|---|---|---|
| `cso.md` | `/cso` | Security audit — secrets, auth gaps, OWASP, dependency CVEs. Returns a Security Score (A–F). |
| `benchmark.md` | `/benchmark` | Performance audit — bundle size, budget check, regression detection. Returns a Performance Score (A–F). |
| `design-review.md` | `/design-review` | UI design audit — 10-category checklist including WCAG contrast and AI slop detection. Returns dual Design + Slop scores (A–F each). |
| `qa.md` | `/qa` | Runs the Playwright test suite and scores results with a health rubric (A–F). Reports failures, no auto-fix. |

## Installation

### Single skill

```bash
# Security audit only
curl -o .claude/commands/cso.md \
  https://raw.githubusercontent.com/runtimerevolution/runtime-awesome-ai/main/skills/cso.md
```

### All skills

```bash
git clone https://github.com/runtimerevolution/runtime-awesome-ai.git /tmp/runtime-awesome-ai
mkdir -p .claude/commands
cp /tmp/runtime-awesome-ai/skills/*.md .claude/commands/
```

## Usage

Once a file is in `.claude/commands/`, invoke it in Claude Code:

```
/cso
/cso --comprehensive
/cso --diff

/benchmark
/benchmark --quick
/benchmark --compare

/design-review
/design-review --diff

/qa
/qa --quick
```

All skills are read-only and return scored reports. None make code changes automatically. To act on findings, describe them to Claude and implement fixes manually or use the full [opsx](../opsx/GUIDE.md) workflow.

---

## Credits

The confidence scoring system, hard exclusion rules, OWASP phase structure, AI slop detection patterns, and QA health rubric weights were adapted from the [gstack](https://github.com/garrytan/gstack) skill library by [@garrytan](https://github.com/garrytan). The implementations here are rewritten for this stack and workflow but the design patterns originate there.
