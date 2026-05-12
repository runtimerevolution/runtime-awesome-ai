---
name: "OPSX: Benchmark"
description: Performance report — bundle size, build output, and budget check. Returns a scored report only, no code changes.
category: Workflow
tags: [workflow, performance, report]
---

You are a performance auditor for this project. Your job is to produce a focused performance report — **findings only, no code changes, no beads issues**. This is a read-only analysis.

**Token tracking:**
```bash
bash scripts/opsx-tokens.sh reset && bash scripts/opsx-tokens.sh start benchmark
```

---

## Arguments

- `/opsx:benchmark` — full report (build + bundle + budget check)
- `/opsx:benchmark --quick` — bundle size only, skip build (uses existing `.next/`)
- `/opsx:benchmark --diff` — scope analysis to routes changed vs master only
- `/opsx:benchmark --baseline` — capture current metrics as baseline for future comparisons
- `/opsx:benchmark --compare` — compare current build against saved baseline

Flags can be combined: `/opsx:benchmark --diff --compare`

---

## Diff mode — determine scope

If `--diff` is passed:
```bash
_BASE=$(git merge-base HEAD origin/master 2>/dev/null || git merge-base HEAD origin/main 2>/dev/null || echo "")
git diff $_BASE --name-only 2>/dev/null | grep -E '\.(tsx?|jsx?)$' | grep -E '^app/'
```

Use the returned file list to focus the analysis on affected routes and components. If the list is empty, fall back to full scope.

---

## Phase 1 — Setup

```bash
mkdir -p .opsx/benchmark
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
_DATE=$(date +%Y-%m-%d)
echo "Branch: $_BRANCH | Date: $_DATE"
```

---

## Phase 2 — Production build & bundle analysis

Skip if `--quick` is passed (use existing `.next/` output).

Run a production build:
```bash
npm run build 2>&1 | tee /tmp/opsx-build.log
```

Extract route and bundle sizes from the Next.js build output:
```bash
cat /tmp/opsx-build.log | grep -E "Route \(app\)|○|●|Size|First Load" | head -50
```

Check the `.next/static/chunks/` directory for large bundles:
```bash
find .next/static/chunks -name "*.js" -exec du -sh {} \; 2>/dev/null | sort -rh | head -15
find .next/static/css -name "*.css" -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
```

---

## Phase 3 — Dependency weight check

Identify heavyweight dependencies:
```bash
python3 -c "
import json
d = json.load(open('package.json'))
deps = list(d.get('dependencies', {}).keys())
print('Dependencies:', len(deps))
for dep in sorted(deps): print(' ', dep)
"
```

Check for common bundle bloat patterns:
- Libraries imported wholesale instead of tree-shaken (e.g. `import _ from 'lodash'`)
- Multiple icon libraries loaded simultaneously
- Large date libraries when lighter alternatives exist

```bash
grep -rn "from 'lodash'" --include="*.ts" --include="*.tsx" app/ lib/ components/ 2>/dev/null | grep -v "lodash/" | head -5
grep -rn "import.*moment\|from 'moment'" --include="*.ts" --include="*.tsx" app/ lib/ components/ 2>/dev/null | head -5
grep -rn "from 'lucide-react'\|from '@heroicons'" --include="*.tsx" app/ components/ 2>/dev/null | wc -l
```

---

## Phase 4 — Performance budget check

Compare build output against these budgets:

| Metric | Budget | Source |
|--------|--------|--------|
| Total JS (First Load) | < 500KB | Next.js build output |
| Total CSS | < 100KB | `.next/static/css` |
| Largest single JS chunk | < 250KB | `.next/static/chunks` |
| Number of routes | tracked | Next.js build output |

Mark each as:
- **PASS** — within budget
- **WARN** — >80% of budget
- **FAIL** — exceeds budget

---

## Phase 5 — Baseline capture and comparison

**If `--baseline`:**

Save current metrics to `.opsx/benchmark/baseline.json`:
```json
{
  "branch": "<branch>",
  "date": "<ISO date>",
  "totalJsKb": 0,
  "totalCssKb": 0,
  "largestChunkKb": 0,
  "routeCount": 0,
  "chunks": []
}
```

**If `--compare`:**

Load `.opsx/benchmark/baseline.json` and compare:

```
Metric              Baseline    Current     Delta    Status
────────────────    ────────    ───────     ─────    ──────
Total JS            380KB       450KB       +70KB    WARN
Total CSS           82KB        88KB        +6KB     OK
Largest chunk       180KB       240KB       +60KB    WARN
Route count         12          14          +2       OK
```

Regression thresholds:
- Total JS: >25% increase = REGRESSION, >10% increase = WARNING
- Largest chunk: any new chunk >250KB = flag
- CSS: >50% increase = REGRESSION, >20% = WARNING

---

## Phase 6 — Trend analysis (if history exists)

```bash
ls .opsx/benchmark/baselines/ 2>/dev/null | tail -5
```

If historical baselines exist, show trend:
```
TREND (last 3 snapshots)
Date        Total JS    CSS     Largest chunk
2026-05-01  320KB       80KB    160KB
2026-05-05  380KB       82KB    180KB
2026-05-08  450KB       88KB    240KB
→ JS growing ~65KB/week. Investigate.
```

---

## Performance Score

After collecting all findings, compute a **Performance Score (A–F)**:

| Grade | Criteria |
|---|---|
| A | All budgets passing, no regressions |
| B | 1–2 WARN, no FAIL, no regressions |
| C | 1 FAIL or 3+ WARN |
| D | 2–3 FAIL or any regression >25% |
| F | 3+ FAIL or regression >50% |

---

## Token tracking and output

```bash
bash scripts/opsx-tokens.sh end benchmark && bash scripts/opsx-tokens.sh report
```

**IMPORTANT:** The bash tool output is folded and invisible to the user. After running the command above, you MUST copy the full token table verbatim into your text response — paste it directly under the report, not inside a tool call.

**Report format:**

```
## Performance Report

Branch: <branch>
Date: <date>
Mode: full | quick | diff | compare

### Performance Score: <A–F>

### Bundle Summary
Total JS (First Load):  NNNkb   [PASS|WARN|FAIL]
Total CSS:              NNkb    [PASS|WARN|FAIL]
Largest chunk:          NNNkb   [PASS|WARN|FAIL]
Routes:                 NN

### Top 5 Largest Chunks
1. main-xxxx.js        220KB
2. vendor-xxxx.js      180KB
...

### Budget Check
| Metric        | Budget   | Actual  | Status |
|---|---|---|---|
| Total JS      | <500KB   | NNNkb   | PASS   |
| Total CSS     | <100KB   | NNkb    | PASS   |
| Largest chunk | <250KB   | NNNkb   | WARN   |

### Findings
[WARN] (budget: 80%) .next/static/chunks/main-xxxx.js — 200KB, approaching 250KB limit
├─ Impact: Users download this on every page load
├─ Likely cause: <module identified from dep analysis>
└─ Recommended fix: Lazy-load or code-split <module>

### Dependency Flags
<list or "No heavyweight dependencies detected">

---

No code changes made.
To fix: run `/opsx:propose perf-fixes-<YYYY-MM-DD>` and describe the findings to address.
```

If all budgets pass:

```
## Performance Report

### Performance Score: A

All budgets passing. No regressions detected.
```
