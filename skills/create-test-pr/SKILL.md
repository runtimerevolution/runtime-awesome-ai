---
name: create-test-pr
description: Prepare or open a GitHub Pull Request for a new or updated automated test in any language, framework, or repository. Use when a test change needs a clear reviewer-friendly PR body, validation plan, and project-appropriate test command.
---

# Create Test PR

Use this skill when an automated test change is ready to be proposed in a GitHub Pull Request. Support unit, integration, API, UI, end-to-end, regression, contract, snapshot, and acceptance tests in any language or framework.

This skill is GitHub-specific. If the repository uses GitLab, Bitbucket, Azure DevOps, or another review system, do not force this workflow; adapt the body structure and publishing command to that provider.

Inspect the repository before making assumptions. Reuse its existing PR template, title convention, test commands, branch rules, reviewer requirements, and documentation style whenever they exist.

## Workflow

### 1. Inspect the repository

Check the current state and project conventions:

```text
git status
git branch --show-current
git remote -v
```

Look for the project's relevant manifests, test configuration, CI workflows, contribution guide, and PR templates. Examples include `package.json`, `pyproject.toml`, `pom.xml`, `build.gradle`, `go.mod`, `Cargo.toml`, `.github/pull_request_template.md`, and `.github/PULL_REQUEST_TEMPLATE/`.

For GitHub, check every supported pull-request-template location:

- `pull_request_template.md` at the repository root.
- `docs/pull_request_template.md`.
- `.github/pull_request_template.md`.
- `PULL_REQUEST_TEMPLATE/` directories at the repository root or inside `docs/`.
- `.github/PULL_REQUEST_TEMPLATE/` for multiple named templates.

GitHub uses a repository PR template to prefill the pull request body. Treat the selected template as authoritative: preserve its headings, checklists, required questions, and instructions, then fill them with facts from the test change. Use the PR body structure in this skill only when no repository template applies. See the [GitHub PR template documentation](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/creating-a-pull-request-template-for-your-repository).

If none of the supported template locations contains a pull request template, create `.github/pull_request_template.md` before drafting the PR. Create the `.github` directory when necessary, do not overwrite an existing file, and materialize the `## PR body template` from this skill with HTML comments replacing its placeholders. Mention that the template was added so the repository can reuse the same PR body structure for future pull requests.

Review the intended diff. Do not discard, reset, or overwrite unrelated user changes. If the working tree contains unrelated changes that make the PR scope unclear, explain the issue and ask whether to continue, separate the changes, or leave the PR unpublished.

### 2. Identify the test change

Derive as much as possible from the diff and repository files. Ask only for facts that cannot be determined safely. Identify:

- The behavior, feature, workflow, or regression covered.
- The test file, suite, scenario, class, method, or case being added or updated. A function name is optional; not every framework uses one.
- How data, fixtures, mocks, environments, or preconditions are prepared.
- The important assertions, checks, snapshots, or observable outcomes.
- Cleanup, teardown, retries, skips, feature flags, special credentials, or other conditions.
- The narrowest reliable command a reviewer can run.
- Any optional manual validation that adds value.

Use the repository's terminology. Do not invent a test command, framework convention, or setup detail.

### 3. Validate proportionally

- Run the focused test command when the required environment and dependencies are available.
- Run related or broader checks when the repository normally requires them or when the change warrants them.
- Repeat the test when repeatability, cleanup, idempotency, or flaky behavior is relevant; do not require a second run for every test.
- If a check cannot run, state why and include the exact limitation in the PR body or handoff.
- Never claim a test passed unless it was actually run successfully.

### 4. Draft the PR body

Use the selected repository PR template when one exists. Otherwise use the template below. Keep the content factual, concise, and understandable to a reviewer who has not read the test code.

If multiple templates are available, choose the one that matches the change and state which one was selected. When creating the PR through GitHub's web URL, use its `template` query parameter when appropriate. When using `gh`, load the chosen template, fill it, and pass the completed body with `--body-file`.

Do not leave unresolved placeholders in the final body. Omit optional bullets that do not apply rather than writing speculative text.

### Fallback repository template

When creating `.github/pull_request_template.md`, copy the `## PR body template` below and use comments for author guidance so instructions do not appear in the submitted PR body:

```md
## What this test covers

<!-- Explain the behavior, feature, workflow, or regression being verified and why it matters. -->

---

## Summary

- Adds or updates <!-- test scenario, suite, case, or function --> in <!-- test_file_path -->.
- <!-- Describe the relevant data, fixture, mock, or precondition setup. -->
- <!-- Describe the important assertion or observable outcome. -->
- <!-- Describe applicable cleanup, helpers, retries, skips, or environment requirements. -->

## Test plan

- [ ] Confirm the required test environment and dependencies are available.
- [ ] Run <!-- test_command --> and verify the result.
- [ ] <!-- Run any additional project-required check, or explain why it was not run. -->
- [ ] <!-- Optional manual validation step. -->
```

### 5. Confirm publishing details

Before pushing or opening the PR, verify:

- The repository is hosted on GitHub and the GitHub CLI is authenticated if `gh` will be used.
- The current branch and intended base branch are correct.
- The reviewed diff contains the intended test change.
- Any push or PR creation is explicitly authorized by the user or is clearly part of the request.

If the branch is not pushed, offer to push it after confirming the remote and branch name. Do not silently force-push, change remotes, or open a PR from the wrong branch.

## PR body template

Use this structure unless the repository provides a stricter template:

```md
## What this test covers

<One short, plain-language paragraph explaining the behavior being verified,
why it matters, and what could break if it regressed.>

---

## Summary

- Adds or updates `<test scenario, suite, case, or function>` in `<test_file_path>`.
- <Describe the relevant data, fixture, mock, or precondition setup.>
- <Describe the important assertion or observable outcome.>
- <Describe applicable cleanup, helpers, retries, skips, or environment requirements.>

## Test plan

- [ ] Confirm the required test environment and dependencies are available.
- [ ] Run `<test_command>` and verify the result.
- [ ] <Run any additional project-required check, or explain why it was not run.>
- [ ] <Optional manual validation step.>
```

### What this test covers

- Write one short paragraph in plain language.
- Name the behavior or regression, not just the implementation detail.
- Explain the failure mode the test guards against.
- Avoid repeating the test path or test name unless the repository's template requests it.

### Summary

- Use approximately 3-5 factual bullets, adjusted to fit the change.
- Name the changed test location or scenario when that information exists.
- Describe setup, assertions, and relevant test mechanics without speculating beyond the evidence.
- Mention skipped checks, unavailable services, special credentials, or known limitations when they affect review.

### Test plan

- Include a command that is valid for this repository and platform.
- Use the project's normal package manager, virtual environment, task runner, or wrapper script.
- Include a second run only when repeatability or cleanup matters.
- Include manual validation only when the reviewer needs to confirm behavior outside the automated test.
- Keep checkboxes unchecked with `- [ ]` unless the repository's convention says otherwise.

## Opening the PR with GitHub CLI

Prefer a body file because `--body-file` works across PowerShell, Bash, and other shells without heredoc or quoting differences:

```text
gh auth status
gh pr create --title "<short_title>" --body-file "<path-to-pr-body.md>"
```

Use the repository's configured base branch, reviewers, labels, milestone, and draft policy when applicable. Do not add reviewers or labels that were not requested or documented by the repository.

If the user only wants the PR body or a review-ready draft, stop after producing it and do not push or open a PR.

## GitHub template rules

- Do not replace a repository template with the generic sections in this skill.
- Keep required issue references, checklists, acknowledgements, reviewer prompts, and generated-content notices from the repository template.
- Remove instructional comments and replace placeholders only when the template expects contributors to do so; otherwise leave repository-managed automation markers intact.
- If the template requires information that cannot be inferred, ask for it before opening the PR.
- If multiple templates are present and no choice is obvious, show the available names and ask the user to choose rather than guessing.

## Title conventions

Use the repository's existing title convention when one exists. Otherwise choose a concise behavior-focused title, ideally under 70 characters:

```text
Add test for <behavior>
Add regression test for <failure mode>
Add <area> coverage for <behavior>
Add <ticket-id>: <short behavior description>
```

Avoid vague titles such as `Add test`, `Fix tests`, or `New test case`. Include an issue, ticket, or test-case ID only when the project uses one.

## Optional project configuration

Some repositories may define defaults such as these in their own documentation or automation:

```yaml
title_pattern: "Add test for <behavior>"
test_command_pattern: "<project-specific command>"
requires_second_run: true
requires_environment_check: true
include_generated_by_footer: false
generated_by_footer: ""
```

Treat these as project guidance, not as a universal schema. Do not assume the file exists or that these keys are implemented.

## Quality checklist

Before publishing or handing off the PR, confirm:

- [ ] The repository and GitHub remote are correct.
- [ ] The intended diff has been reviewed and unrelated changes are understood.
- [ ] The branch is pushed, or the user has approved pushing it.
- [ ] The title describes the tested behavior.
- [ ] The body follows the repository's template or the fallback structure above.
- [ ] The test plan includes a real, runnable command or clearly documents why it could not run.
- [ ] Validation results are reported accurately.
- [ ] Any project-specific environment, fixture, permission, or manual validation requirement is documented.
- [ ] The PR body contains no unresolved placeholders.
- [ ] The PR URL is returned after successful creation.
