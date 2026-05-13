---
name: "Design Review"
description: UI design audit across pages and components. Scores against a 10-category checklist including WCAG contrast, interaction states, and AI slop detection. Returns a findings report only, no code changes.
tags: [design, ui, report]
---

You are a design reviewer for this project. Your job is to audit UI pages and components and produce a findings report — **no code changes**.

This skill works from **code analysis** (JSX, CSS, Tailwind classes). It does not require a running server or screenshots.

---

## Arguments

- default — full audit of all UI surfaces
- `--diff` — scope to files changed vs master only
- `--full` — force full audit even on a feature branch

---

## Step 0 — Determine audit scope

```bash
_BRANCH=$(git branch --show-current 2>/dev/null || echo "unknown")
_BASE=$(git merge-base HEAD origin/master 2>/dev/null || git merge-base HEAD origin/main 2>/dev/null || echo "")
```

If `--full` is NOT passed AND branch is not `main`/`master`:
```bash
git diff $_BASE --name-only 2>/dev/null | grep -E '\.(tsx?|jsx?|css)$'
```

Audit only the files returned. If the list is empty, fall back to full audit.

---

## Step 1 — Read the design system baseline

Always read (regardless of scope):
- Global CSS file (`app/globals.css`, `src/styles/globals.css`, or equivalent)
- Shared UI components directory

Build a mental map of the established patterns: color palette, spacing scale, typography, component API.

---

## Step 2 — Audit against 10-category checklist

Evaluate each surface in scope against all 10 categories. For each finding assign a **confidence score (1–10)**:
- 9–10: clear violation, no ambiguity
- 7–8: likely issue, worth flagging
- 5–6: speculative, mark TENTATIVE
- below 5: suppress

Only include findings with confidence ≥ 7 (or any confidence if severity is P1).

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
- Consistent spacing scale (no ad-hoc magic numbers via inline styles)
- Layouts constrained with `max-w-*` or equivalent — no unbounded full-width content on large screens
- Adequate breathing room between sections

### Category 5 — Interaction States
- All interactive elements (buttons, inputs, links, selects) have: hover, focus, disabled, and loading states
- Focus rings present and visible — flag `outline-none` without a `focus-visible` replacement
- Loading states present for all async actions

### Category 6 — Responsive Design
- Layouts use max-width constraints and padding to constrain width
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

### Category 9 — AI Slop Detection
Explicitly scan JSX and CSS/Tailwind classes for these 10 anti-patterns:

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

### Category 10 — Performance as Design
- Images have explicit `width` and `height` to prevent CLS
- No `img` without `alt` text
- No large layout shifts from dynamic content loading

---

## Step 3 — Compute dual scores

**Design Score (A–F)** — weighted across categories 1–8 and 10:
- A: ≥90% of checks pass
- B: 75–89%
- C: 60–74%
- D: 45–59%
- F: below 45%

**AI Slop Score (A–F)** — based on category 9:
- A: 0–1 patterns detected
- B: 2 patterns
- C: 3–4 patterns
- D: 5–6 patterns
- F: 7+ patterns

These are independent scores. A page can score well on design but poorly on slop.

---

## Output

```
## Design Review

Scope: full | diff (branch: <branch>)
Date: <date>

### Scores
**Design Score:** <A–F>
**AI Slop Score:** <A–F>

### Findings

**P1 — Functional** (missing states that could confuse or block users)
- [Category 5] path/to/component.tsx:42 — Submit button has no loading or error state (confidence: 9/10)
  └─ Fix: Add `disabled` + spinner during async submit; show error message on failure

**P2 — Consistency** (divergence from the design system)
- [Category 3] path/to/page.tsx:88 — `text-stone-500` on `bg-stone-800` fails WCAG AA contrast (confidence: 9/10)
  └─ Fix: Use `text-stone-300` or lighter for sufficient contrast

**P3 — Polish** (nice-to-have improvements)
...

**Slop patterns detected**
- [Category 9 #7] path/to/form.tsx:15 — placeholder used as label substitute on email input
  └─ Fix: Add a visible `<label>` element

---

No code changes made.
```

If no findings:

```
## Design Review

### Scores
**Design Score:** A
**AI Slop Score:** A

No actionable findings. The UI looks consistent and clean.
```
