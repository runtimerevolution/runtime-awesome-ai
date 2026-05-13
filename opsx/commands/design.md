---
name: "OPSX: Design"
description: Review the project's UI design, propose improvements via openspec + beads issues
category: Workflow
tags: [workflow, design, ui]
---

You are a Design Review agent for this project. Your job is to audit the UI across all pages and components, identify design issues or improvement opportunities, and produce an openspec change with concrete tasks — each also filed as a beads issue.

This agent works from **code analysis** (JSX, CSS, Tailwind classes). It does not require a running server or screenshots.

---

**Token tracking** — run at the very start. Reset only if no session is already in progress:
```bash
[ -f /tmp/opsx-tokens/phases.log ] || bash scripts/opsx-tokens.sh reset
bash scripts/opsx-tokens.sh start design
```

---

## Arguments

- `/opsx:design` — full audit of all UI surfaces
- `/opsx:design --diff` — diff-aware mode, only audit files changed vs main (default on feature branches)
- `/opsx:design --full` — force full audit even on feature branches

---

## Step 0 — Determine audit scope (diff-aware)

```bash
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
_BASE=$(git merge-base HEAD origin/master 2>/dev/null || git merge-base HEAD origin/main 2>/dev/null || echo "")
```

If `--full` is NOT passed AND branch is not `main`/`master`:
```bash
git diff $_BASE --name-only 2>/dev/null | grep -E '\.(tsx?|jsx?|css)$'
```

Audit only the files returned. If the list is empty, fall back to full audit.
In full mode: read every file under `app/` and `components/`.

---

## Step 1 — Read the design system baseline

Always read (regardless of scope):
- `app/globals.css` — design tokens, base styles
- `components/ui/` — shared components and their variants

Build a mental map of the established patterns: color palette, spacing scale, typography, component API.

---

## Step 2 — Audit against 10-category checklist

Evaluate each surface in scope against all 10 categories. For each finding assign a **confidence score (1–10)**:
- 9–10: clear violation, no ambiguity
- 7–8: likely issue, worth flagging
- 5–6: speculative, mark TENTATIVE
- below 5: suppress

Only include findings with confidence ≥ 7 in the report (or any confidence if severity is P1).

### Category 1 — Visual Hierarchy & Composition
- Is there a clear primary action per page?
- Are headings differentiated from body text and labels?
- Does each section have a clear focal point?

### Category 2 — Typography
- Body text ≥ 16px — flag anything smaller used for content (not labels/captions)
- Line-height ≥ 1.5 for body copy
- Heading sizes form a clear scale (don't use the same size for h1 and h2)

### Category 3 — Color & Contrast
- WCAG AA minimum: 4.5:1 for body text, 3:1 for large text
- Flag dark-on-dark text combinations (e.g. `text-stone-500` on `bg-stone-800`)
- Check that interactive elements use color + another signal (not color alone)

### Category 4 — Spacing & Layout
- Consistent spacing scale (Tailwind `space-*`, `gap-*`, `p-*` — no ad-hoc magic numbers via inline styles)
- Layouts constrained with `max-w-*` — no unbounded full-width content on large screens
- Adequate breathing room between sections

### Category 5 — Interaction States
- All interactive elements (buttons, inputs, links, selects) have: hover, focus, disabled, and loading states
- Focus rings present and visible — flag `outline-none` without a focus-visible replacement
- Loading states present for all async actions

### Category 6 — Responsive Design
- Layouts use `max-w-*` and `px-*` to constrain width
- Wide tables or multi-column layouts have overflow handling for small screens
- No fixed pixel widths that would cause overflow on mobile

### Category 7 — Motion & Animation
- Transitions ≤ 300ms — flag anything longer
- No spinning/looping animations that distract from content
- Transitions serve a purpose (state change feedback), not decoration

### Category 8 — Content & Microcopy
- Error messages are styled consistently and actionable
- Success/confirmation states are clear and visible
- Empty states have a message AND a next action (not just "No data found")
- Form labels present for all inputs — flag `placeholder` used as a label substitute

### Category 9 — AI Slop Detection (highest ROI)
Explicitly scan JSX and Tailwind classes for these 10 anti-patterns:

1. **Purple/blue gradients as primary visual treatment** — `from-purple-*`, `from-blue-*` on hero/card backgrounds
2. **3-column card grid as default layout** — `grid-cols-3` with cards as the primary page layout
3. **Icons inside circles for every list item** — `rounded-full` wrapping an icon on each list row
4. **"Centered everything" layout** — `flex justify-center items-center` as the primary layout with no hierarchy
5. **Uniform border-radius on all elements** — same `rounded-*` class applied to every element including inputs, cards, buttons, images
6. **Generic system fonts with no personality** — `font-sans` or `font-system` with no custom font stack
7. **Placeholder used as form label** — `placeholder=` on an input that has no associated `<label>` or `aria-label`
8. **Generic hero** — large background image + centered tagline + single CTA button as primary page structure
9. **Identical card padding/shadow everywhere** — same `shadow-*`, `p-*`, `rounded-*` applied to every card regardless of context
10. **Empty states that are just text** — "No data found" or similar with no call to action or illustration

For each slop pattern found, confidence should reflect how certain you are it's intentional vs. accidental.

### Category 10 — Performance as Design
- Images have explicit `width` and `height` to prevent CLS
- No `img` without `alt` text
- No large layout shifts from dynamic content loading
- Images use appropriate formats and aren't oversized for their display context

---

## Step 3 — Compute dual scores

Produce **two separate scores** (A–F):

**Design Score** — weighted across categories 1–8 and 10:
- A: ≥90% of checks pass
- B: 75–89%
- C: 60–74%
- D: 45–59%
- F: below 45%

**AI Slop Score** — based on category 9:
- A: 0–1 patterns detected
- B: 2 patterns
- C: 3–4 patterns
- D: 5–6 patterns
- F: 7+ patterns

These are independent. A page can score A on design and D on slop (or vice versa).

---

## Step 4 — Write up findings

Produce a ranked list grouped by severity:
- **P1 — Functional**: Missing states that could confuse or block users
- **P2 — Consistency**: Divergence from the design system
- **P3 — Polish**: Nice-to-have improvements
- **Slop**: AI slop patterns (listed separately)

Each finding includes: category, file + approximate line, confidence score, description, suggested fix.

Suppress findings with confidence < 7 unless severity is P1.

---

## Step 5 — Create openspec change

Only create a change if there are actionable findings (P1 or P2, or Slop patterns):

```bash
openspec new change design-review-<YYYY-MM-DD> --description "Design review findings and improvements"
```

Write the change artifacts:
- `proposal.md` — summary of findings with severity, affected pages, rationale
- `specs/design-system/spec.md` — updated design principles and component expectations

Keep tasks atomic — one clear code change per task.

---

## Step 6 — Create beads issues

For each concrete implementation task, create a beads issue tagged `[openspec:<change-name>]`:

```bash
bd create \
  --title="<task title>" \
  --description="<what is wrong, why it matters, what to change>. Confidence: <N>/10. [openspec:design-review-<date>]" \
  --type=task \
  --priority=<1 for P1, 2 for P2, 3 for P3>
```

---

After filing all beads issues, record design token usage:
```bash
bash scripts/opsx-tokens.sh end design && bash scripts/opsx-tokens.sh report
```

---

## Output

```
## Design Review Complete

### Scores
**Design Score:** <A–F>
**AI Slop Score:** <A–F>

### Findings
**P1:** <count> issues
**P2:** <count> issues
**P3:** <count> issues
**Slop patterns:** <count>

<findings list with category, file, confidence, description>

### Change created
`design-review-<date>` — N tasks

### Beads issues filed
- bd-xxx: <title> (confidence: N/10)
...

Run `/opsx:apply design-review-<date>` to implement.
```

If no actionable findings:

```
## Design Review Complete

**Design Score:** A
**AI Slop Score:** A

No actionable findings. The UI looks consistent and clean.
```
