# skills

Reusable AI development workflows provided in two formats: standalone Claude Code slash-command files and directory-based skills with a `SKILL.md` entry point and optional references.

The standalone commands are report-only counterparts to the [opsx](../opsx/GUIDE.md) workflow commands. The directory-based skills cover test automation, QA, documentation, and repository maintenance without assuming a specific language or framework.

## Standalone slash commands

| File | Command | What it does |
|---|---|---|
| `cso.md` | `/cso` | Security audit — secrets, auth gaps, OWASP, dependency CVEs. Returns a Security Score (A–F). |
| `benchmark.md` | `/benchmark` | Performance audit — bundle size, budget check, regression detection. Returns a Performance Score (A–F). |
| `design-review.md` | `/design-review` | UI design audit — 10-category checklist including WCAG contrast and AI slop detection. Returns dual Design + Slop scores (A–F each). |
| `qa.md` | `/qa` | Runs the Playwright test suite and scores results with a health rubric (A–F). Reports failures, no auto-fix. |

## Workflow skills

| Directory | Skill | What it does |
|---|---|---|
| [`analyze-test`](analyze-test/SKILL.md) | `analyze-test` | Explains an automated test, its setup, dependencies, assertions, environment, and fragility in plain English. |
| [`api-testing`](api-testing/SKILL.md) | `api-testing` | Adds and maintains focused API health, contract, authentication, and backend smoke coverage. |
| [`auth-and-session-debugging`](auth-and-session-debugging/SKILL.md) | `auth-and-session-debugging` | Diagnoses login, session reuse, stored auth state, token expiry, redirects, and authenticated fixture failures. |
| [`automation`](automation/SKILL.md) | `automation` | Guides changes to tests, page objects, fixtures, helpers, runner configuration, and automation utilities. |
| [`create-test-pr`](create-test-pr/SKILL.md) | `create-test-pr` | Prepares reviewer-friendly pull requests for automated test changes, including validation details. |
| [`dataset-aware-testing`](dataset-aware-testing/SKILL.md) | `dataset-aware-testing` | Keeps tests stable across seeded, synthetic, environment-backed, and shared live datasets. |
| [`diff-hygiene`](diff-hygiene/SKILL.md) | `diff-hygiene` | Keeps repository changes minimal and free of whitespace errors, debug remnants, generated churn, and accidental files. |
| [`documentation-rules`](documentation-rules/SKILL.md) | `documentation-rules` | Applies repository conventions to requirements, onboarding guides, diagrams, manual test cases, and other documentation. |
| [`domain-rules`](domain-rules/SKILL.md) | `domain-rules` | Grounds implementation and test expectations in business rules, roles, permissions, entities, and state transitions. |
| [`e2e-flow-bootstrapping`](e2e-flow-bootstrapping/SKILL.md) | `e2e-flow-bootstrapping` | Turns placeholder or lower-level coverage into a reliable first end-to-end user flow. |
| [`generate-test-cases`](generate-test-cases/SKILL.md) | `generate-test-cases` | Generates automated tests from requirements, specifications, workflows, and existing project conventions. |
| [`helper-testing`](helper-testing/SKILL.md) | `helper-testing` | Tests helpers, adapters, fixture wrappers, and pure utilities at the smallest useful boundary. |
| [`live-selector-discovery`](live-selector-discovery/SKILL.md) | `live-selector-discovery` | Discovers and validates UI selectors against the rendered DOM when documented locators are stale or incomplete. |
| [`refresh-auth`](refresh-auth/SKILL.md) | `refresh-auth` | Refreshes expired or invalid test authentication through the repository's supported login and storage workflow. |
| [`review-test-cases`](review-test-cases/SKILL.md) | `review-test-cases` | Reviews automated tests for requirement coverage, correctness, reliability, conventions, and security. |
| [`role-matrix-testing`](role-matrix-testing/SKILL.md) | `role-matrix-testing` | Expands coverage across documented actors, roles, permissions, actions, editability, and visibility scopes. |
| [`run-tests`](run-tests/SKILL.md) | `run-tests` | Runs full or focused test suites with repository-supported commands, filters, environments, and result reporting. |
| [`script-maintenance`](script-maintenance/SKILL.md) | `script-maintenance` | Maintains scripts and command-line utilities while preserving interfaces, side effects, exit codes, and compatibility. |
| [`smoke-test-design`](smoke-test-design/SKILL.md) | `smoke-test-design` | Decides which fast, critical checks belong in smoke coverage rather than deeper test layers. |
| [`suggest-rule-updates`](suggest-rule-updates/SKILL.md) | `suggest-rule-updates` | Captures reusable lessons from completed work as concrete project-rule, skill, requirement, or documentation proposals. |
| [`ui-shell-vs-behavior-coverage`](ui-shell-vs-behavior-coverage/SKILL.md) | `ui-shell-vs-behavior-coverage` | Separates UI shell, interaction, permission, and business-outcome coverage for clearer, less brittle tests. |
| [`update-requirements`](update-requirements/SKILL.md) | `update-requirements` | Creates and maintains evidence-backed requirements and feature specifications without inventing missing behavior. |

## Installation

### Single skill

```bash
# Install a standalone security-audit command
curl -o .claude/commands/cso.md \
  https://raw.githubusercontent.com/runtimerevolution/runtime-awesome-ai/main/skills/cso.md

# Install one directory-based skill
mkdir -p .claude/skills
cp -R /path/to/runtime-awesome-ai/skills/analyze-test .claude/skills/
```

### All skills

```bash
git clone https://github.com/runtimerevolution/runtime-awesome-ai.git /tmp/runtime-awesome-ai
mkdir -p .claude/commands
cp /tmp/runtime-awesome-ai/skills/*.md .claude/commands/

mkdir -p .claude/skills
find /tmp/runtime-awesome-ai/skills -mindepth 1 -maxdepth 1 -type d \
  -exec cp -R {} .claude/skills/ \;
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

Directory-based skills are selected by their name or by asking for the workflow they describe, for example: “use `analyze-test` to explain this test” or “use `generate-test-cases` for this requirement.” Read each skill's `SKILL.md` for its complete workflow, rules, and any required reference files.

The four standalone slash commands are read-only and return scored reports. Directory-based skills may inspect or change files when their workflow and the user's request call for it.

---

## Credits

The confidence scoring system, hard exclusion rules, OWASP phase structure, AI slop detection patterns, and QA health rubric weights were adapted from the [gstack](https://github.com/garrytan/gstack) skill library by [@garrytan](https://github.com/garrytan). The implementations here are rewritten for this stack and workflow but the design patterns originate there.
