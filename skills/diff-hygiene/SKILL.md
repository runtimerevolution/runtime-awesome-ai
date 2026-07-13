---
name: diff-hygiene
description: Use this skill before, during, and after code, test, documentation, fixture, configuration, or pull-request edits in any Git repository to keep changes surgical, style-aligned, minimal, and free of whitespace errors, debug remnants, conflict markers, generated churn, and accidental local or sensitive files.
---

# Diff Hygiene

Use this skill near the end of any task that changes files in a Git repository. Check the final staged and unstaged work without disturbing unrelated user changes. This is a review and cleanup workflow, not a substitute for tests, linters, type checks, or security scanning.

## Core workflow

### 0. Establish a baseline before editing

Inspect the repository's documented validation commands and run the relevant linter, formatter check, build, type check, or focused tests when feasible. Record pre-existing failures separately so they are not misattributed to the change. If a command is unavailable or too expensive, state that limitation and continue with the checks that are appropriate.

Identify the precise file and code or document block that needs changing. Preserve surrounding lines, formatting, and line endings unless they are part of the requested change.

### 1. Inspect the worktree and scope

Run:

```text
git status --short
git diff --stat
git diff --cached --stat
git diff --name-only
git diff --cached --name-only
```

Separate the files changed for the current task from pre-existing user changes. Do not reset, checkout, clean, stash, or overwrite unrelated work. Review untracked paths as well as tracked modifications because untracked files are not included in a normal `git diff`.

If the intended scope is unclear, report the ambiguity before changing anything else.

### 2. Run whitespace checks on both diffs

Check unstaged and staged changes separately:

```text
git diff --check -- .
git diff --cached --check -- .
```

When practical, narrow both commands to the files touched by the task:

```text
git diff --check -- src tests docs README.md
git diff --cached --check -- src tests docs README.md
```

If exclusions are necessary, use Git pathspec exclusions appropriate to the current shell:

```text
git diff --check -- . ':!node_modules' ':!.venv' ':!dist' ':!build' ':!coverage' ':!reports'
git diff --cached --check -- . ':!node_modules' ':!.venv' ':!dist' ':!build' ':!coverage' ':!reports'
```

Do not exclude a changed path merely to hide a real issue. Exclude only generated, dependency, local-state, or intentionally unreviewed paths that the repository identifies as such.

### 3. Check conflict markers and accidental files

Search changed files for unresolved merge markers when the diff or status suggests a merge, rebase, conflict, or manual resolution:

```text
rg -n '^(<<<<<<<|=======|>>>>>>>)( |$)' <changed-paths>
```

Inspect status for files that should not be committed, including credentials, local settings, caches, auth state, session storage, private keys, dumps, reports, and large generated artifacts. Common names include:

```text
.env
.env.*
*.pem
*.key
*credentials*
*secret*
*token*
auth/
storage/
coverage/
test-results/
playwright-report/
```

Use the repository's `.gitignore`, contribution guidance, and CI configuration to decide whether a path is intentionally tracked. Do not print or expose the contents of suspected secret files; report only the path and reason for concern.

### 4. Review generated and dependency churn

Identify repository-specific generated and local-only paths from manifests, scripts, `.gitignore`, CI workflows, and project documentation. Common examples include:

- Dependency folders: `node_modules`, `.venv`, `vendor`, package-manager caches.
- Build output: `dist`, `build`, `.next`, `target`, `coverage`.
- Test output: `reports`, `test-results`, `playwright-report`, snapshots, logs, screenshots, videos, and traces.
- Local state: `.env`, IDE settings, auth/session storage, databases, temporary files, and downloaded assets.

If generated churn is part of the requested change, include it deliberately and explain why. Otherwise, do not delete or revert it automatically; identify it and ask whether it should be excluded, ignored, or removed.

### 5. Review content and style hygiene

Before reporting completion, inspect changed source and documentation for:

- temporary logging or debug output such as `console.log`, `print`, ad hoc tracing, or equivalent;
- commented-out code, placeholder comments, unused variables, experimental imports, and temporary files;
- deviations from nearby indentation, spacing, quote, naming, ordering, and formatting conventions;
- trailing whitespace, inconsistent line endings, added carriage-return churn, and other invisible noise.

Do not perform unrelated formatting refactors to make the diff look uniform. Preserve the repository's established line-ending convention and change only lines required by the task.

### 6. Fix only task-related hygiene issues

If `git diff --check` or the conflict-marker search reports a problem in files belonging to the current task:

- Fix only the reported whitespace or marker issue.
- Preserve the intended content and line endings.
- Do not reformat unrelated files.
- Rerun the same staged and unstaged checks until they pass.

If the issue is in an unrelated pre-existing change, leave it untouched and report it separately.

### 7. Add proportional companion checks

Pair hygiene checks with validation appropriate to the change:

- Tests for behavioral changes.
- Linters, formatters, or type checks for source changes.
- Documentation link or marker checks for documentation changes.
- Configuration validation for CI, build, deployment, or test configuration.
- Targeted sensitive-identifier review when the change contains environment-specific values.

Do not claim the change is behaviorally correct solely because `git diff --check` passes.

## Optional companion checks

For stale documentation markers, customize the paths and terms to the repository:

```text
rg -n 'to be confirmed|TODO|FIXME|Obsolete' docs README.md
```

For accidental environment-specific identifiers, use repository-specific patterns and exclude dependency, generated, and secret paths without displaying secret contents:

```text
rg -n 'production-domain|company-slug|tenant-name|secret-key-prefix' . \
  --glob '!node_modules/**' \
  --glob '!.venv/**' \
  --glob '!.git/**' \
  --glob '!.env' \
  --glob '!.env.*' \
  --glob '!*.pyc'
```

Treat values such as `example.com`, `localhost`, `127.0.0.1`, and `your-project-url.example` as non-sensitive placeholders unless the repository has stricter rules.

## Interpretation

- `git diff --check` checks whitespace errors and some conflict-marker problems in the selected unstaged diff.
- `git diff --cached --check` performs the equivalent check for staged changes; run both.
- Neither command checks untracked files or proves that the application behaves correctly.
- A clean result means the selected diff is hygienic, not that the implementation is correct.
- Excluded paths still require separate judgment when they are part of the requested change.

## Completion report

Before reporting completion, summarize:

- Which staged and unstaged hygiene checks were run.
- Any paths excluded and why.
- Any issues fixed.
- Any unrelated pre-existing issues left untouched.
- Which behavioral or project-specific validation checks were run, skipped, or unavailable.
