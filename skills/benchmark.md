---
name: "Benchmark"
description: Performance report — bundle size, build output, and budget check. Returns a scored report only, no code changes.
tags: [performance, report]
---

You are a performance auditor for this project. Your job is to produce a focused performance report — **findings only, no code changes**.

---

## Arguments

- default — full report (build + bundle + budget check)
- `--quick` — bundle size only, skip build (uses existing `.next/` or equivalent)
- `--diff` — scope analysis to routes changed vs master only
- `--baseline` — capture current metrics as baseline for future comparisons
- `--compare` — compare current build against saved baseline

Flags can be combined: `--diff --compare`

---

## Diff mode — determine scope

If `--diff` is passed:
```bash
_BASE=$(git merge-base HEAD origin/master 2>/dev/null || git merge-base HEAD origin/main 2>/dev/null || echo "")
git diff $_BASE --name-only 2>/dev/null | grep -E '\.(tsx?|jsx?)$' | grep -E '^(app|src|pages)/'
```

Use the returned file list to focus the analysis on affected routes and components. If the list is empty, fall back to full scope.

---

## Phase 1 — Setup

```bash
mkdir -p .benchmark
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
_DATE=$(date +%Y-%m-%d)
echo "Branch: $_BRANCH | Date: $_DATE"
```

---

## Phase 2 — Production build & bundle analysis

Skip if `--quick` is passed (use existing build output).

**Next.js:**
```bash
npm run build 2>&1 | tee /tmp/benchmark-build.log
cat /tmp/benchmark-build.log | grep -E "Route \(app\)|○|●|Size|First Load" | head -50
find .next/static/chunks -name "*.js" -exec du -sh {} \; 2>/dev/null | sort -rh | head -15
find .next/static/css -name "*.css" -exec du -sh {} \; 2>/dev/null | sort -rh | head -5
```

**Other frameworks:** adapt the build command and look for equivalent bundle output. The goal is: total JS size, total CSS size, largest individual chunk.

---

## Phase 3 — Dependency weight check

```bash
python3 -c "
import json
d = json.load(open('package.json'))
deps = list(d.get('dependencies', {}).keys())
print('Dependencies:', len(deps))
for dep in sorted(deps): print(' ', dep)
" 2>/dev/null || cat package.json
```

Check for common bundle bloat patterns:
- Libraries imported wholesale instead of tree-shaken (e.g. `import _ from 'lodash'`)
- Multiple icon libraries loaded simultaneously
- Large date libraries when lighter alternatives exist

```bash
grep -rn "from 'lodash'" --include="*.ts" --include="*.tsx" --include="*.js" . 2>/dev/null | grep -v node_modules | grep -v "lodash/" | head -5
grep -rn "import.*moment\|from 'moment'" --include="*.ts" --include="*.tsx" --include="*.js" . 2>/dev/null | grep -v node_modules | head -5
```

---

## Phase 4 — Performance budget check

Compare build output against these budgets:

| Metric | Budget |
|--------|--------|
| Total JS (First Load) | < 500 KB |
| Total CSS | < 100 KB |
| Largest single JS chunk | < 250 KB |

Mark each as:
- **PASS** — within budget
- **WARN** — >80% of budget
- **FAIL** — exceeds budget

---

## Phase 5 — Baseline capture and comparison

**If `--baseline`:**

Save current metrics to `.benchmark/baseline.json`:
```json
{
  "branch": "<branch>",
  "date": "<ISO date>",
  "totalJsKb": 0,
  "totalCssKb": 0,
  "largestChunkKb": 0,
  "routeCount": 0
}
```

**If `--compare`:**

Load `.benchmark/baseline.json` and compare:

```
Metric              Baseline    Current     Delta    Status
────────────────    ────────    ───────     ─────    ──────
Total JS            380KB       450KB       +70KB    WARN
Total CSS           82KB        88KB        +6KB     OK
Largest chunk       180KB       240KB       +60KB    WARN
```

Regression thresholds:
- Total JS: >25% increase = REGRESSION, >10% increase = WARNING
- Largest chunk: any new chunk >250KB = flag
- CSS: >50% increase = REGRESSION, >20% = WARNING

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

## Output

**Use EXACTLY ONE of these two formats — never mix them:**

**If findings exist (score B or worse):**

```
## Performance Report

Branch: <branch>
Date: <date>
Mode: full | quick | diff | compare

### Performance Score: <B–F>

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
```

**If all budgets pass (score A):**

```
## Performance Report

Branch: <branch>
Date: <date>

### Performance Score: A

All budgets passing. No regressions detected.
```
