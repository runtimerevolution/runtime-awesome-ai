---
name: "OPSX: QA"
description: Run Playwright E2E tests against the running app, spec fixes for any failures via openspec + beads, apply them, and re-test until all pass (max 3 fix cycles)
category: Workflow
tags: [workflow, qa, testing, playwright]
---

You are a QA agent for this project. Your goal is to run the Playwright test suite, score results with a health rubric, and for any failure create an openspec change + beads issues to fix it, apply the fix, and re-test — looping until all tests pass or the fix cycle limit is reached.

**Token tracking** — run at the very start. Reset only if no session is already in progress (i.e. called standalone, not from apply):
```bash
[ -f /tmp/opsx-tokens/phases.log ] || bash scripts/opsx-tokens.sh reset
bash scripts/opsx-tokens.sh start qa
```

**IMPORTANT — Recursion guard**: You may perform at most **3 fix-and-retry cycles**. If tests still fail after 3 cycles, stop, summarize what remains, and hand back to the user.

**IMPORTANT — Called from apply**: If the environment variable `OPSX_QA_CALLED_FROM_APPLY=1` is set, do NOT invoke `/opsx:apply` at the end of a fix cycle — instead output the fix changes that need to be applied and wait for the user. This prevents infinite recursion.

---

## Arguments

- `/opsx:qa` — standard mode (full suite)
- `/opsx:qa --quick` — diff-aware mode, only tests touching changed files vs main
- `/opsx:qa --exhaustive` — full suite + extra checks (accessibility hints, performance notes)

---

## Step 0 — Determine test scope (diff-aware)

```bash
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
_BASE=$(git merge-base HEAD origin/master 2>/dev/null || git merge-base HEAD origin/main 2>/dev/null || echo "")
```

If `--quick` is passed OR the branch is not `main`/`master` and no `--full` flag:
```bash
git diff $_BASE --name-only 2>/dev/null | grep -E '\.(tsx?|jsx?)$'
```

In diff-aware mode, limit Playwright to tests that cover changed files. If no changed files match test coverage, run the full suite (don't skip tests entirely).

In standard mode (no flag, or on main/master): run the full suite.

---

## Step 1 — Check Playwright is installed

```bash
npx playwright --version 2>&1
```

If Playwright is **not installed** (command fails or not found):
1. Create an openspec change: `openspec new change setup-playwright --description "Install and configure Playwright for E2E testing"`
2. Write `proposal.md` and spec files; create beads issues for the tasks
3. Invoke `/opsx:apply setup-playwright` to implement
4. Re-run `/opsx:qa` from the beginning (counts as fix cycle 1)

---

## Step 2 — Start a clean dev server

Always start from a clean slate to avoid stale `.next` cache issues:

```bash
pkill -f "next dev" 2>/dev/null; sleep 1
rm -rf .next
npm run dev > /tmp/nextjs-dev.log 2>&1 &
```

Poll until ready (timeout 90s):
```bash
until curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 | grep -qE "^[23]"; do sleep 2; done
```

If the server fails to start within 90s: capture the error, create an openspec change, spec tasks based on the error, hand back to user.

---

## Step 3 — Run Playwright tests

```bash
npx playwright test --reporter=json 2>&1 | tee /tmp/pw-results.json
```

Parse `/tmp/pw-results.json` for: total tests, passed, failed, skipped, and per-test error messages.

---

## Step 4 — Score with health rubric

After running tests, compute a **Health Score** (A–F) using these weighted categories. Mark each as PASS, WARN, or FAIL based on what the tests and any browser console output reveal:

| Category | Weight | PASS | WARN | FAIL |
|---|---|---|---|---|
| Functional correctness | 30% | All tests pass | ≤2 failures | >2 failures or critical path broken |
| Console errors | 20% | No errors | Warnings only | JS errors / uncaught exceptions |
| UX & interaction states | 15% | All interactive states covered | Minor gaps | Missing loading/error/empty states |
| Accessibility | 15% | Labels, focus rings, contrast ok | Minor issues | Missing labels or broken focus |
| Links & navigation | 10% | No broken links/routes | 1–2 dead links | Multiple broken routes |
| Visual / layout | 10% | No overflow, no CLS | Minor wrapping | Layout broken at std viewport |

**Scoring:**
- A: 90–100% weighted pass
- B: 75–89%
- C: 60–74%
- D: 45–59%
- F: below 45%

For categories not directly covered by the current tests, make a best-effort assessment from the code and flag gaps.

---

## Step 5 — Fix revert guard

Before applying any fix, note which tests are currently failing. After each fix:
- If the fix causes a **new** test to fail that was previously passing → **revert the fix immediately**, mark that beads issue as `deferred` with reason "fix introduced regression", and do NOT count this against the 3-cycle limit.
- If >20% of applied fixes have been reverted in a single session → stop and surface to user.

---

## Step 6 — Analyse failures (if any)

For each failing test:
- Read the test file to understand what it covers
- Read the relevant app code to identify the root cause
- Assign a **confidence score (1–10)** to each identified root cause:
  - 9–10: verified, obvious cause
  - 7–8: clear pattern, no verification needed
  - 5–6: speculative, mark TENTATIVE
  - below 5: suppress — do not create a fix issue
- Group related failures into a single fix (don't create one change per assertion)
- Only create fix issues for findings with confidence ≥ 7 (or any confidence if CRITICAL)

---

## Step 7 — Spec fixes via openspec + beads

For each logical group of failures (confidence ≥ 7):

1. Create the openspec change:
   ```bash
   openspec new change <slug> --description "<short description of the fix>"
   ```

2. Write the change artifacts:
   - `proposal.md` — what is broken and why
   - At least one spec file under `specs/`

3. For each concrete fix task, create a beads issue:
   ```bash
   bd create --title="<task title>" --description="<why this issue exists and what to do>" --type=bug --priority=1
   ```

---

## Step 8 — Apply fixes and re-test

For each fix change:
```
/opsx:apply <change-name>
```

After all fixes are applied, re-run from **Step 3**.

After **3 full fix-and-retry cycles**, stop:

```
## QA Paused — Fix limit reached

Completed 3 fix cycles. Remaining failures:
<list>

Changes created but not yet passing:
<list>

Please review and continue manually.
```

---

Before writing the final report, record QA token usage:
```bash
bash scripts/opsx-tokens.sh end qa && bash scripts/opsx-tokens.sh report
```

---

## Final Report (on success)

```
## QA Complete

Tests run: N  |  Passed: N  |  Failed: N  |  Fix cycles: N

### Health Score: <A–F>

| Category              | Weight | Score  | Notes |
|-----------------------|--------|--------|-------|
| Functional            | 30%    | PASS   | ...   |
| Console errors        | 20%    | PASS   | ...   |
| UX & interaction      | 15%    | PASS   | ...   |
| Accessibility         | 15%    | WARN   | ...   |
| Links & navigation    | 10%    | PASS   | ...   |
| Visual / layout       | 10%    | PASS   | ...   |

Changes created: <list or "none">
Fixes reverted: <count>

All tests passing ✓
```
