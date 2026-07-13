---
name: script-maintenance
description: Use this skill when creating or modifying repository scripts, command-line utilities, maintenance jobs, or small wrappers around existing helpers, especially when interface, side effects, exit codes, and compatibility matter.
---

# Script Maintenance

Use this skill when working on scripts under `scripts/` or other small CLI-style utilities. The folder name is retained for compatibility with existing project references; the workflow applies to any repository, runtime, operating system, and script purpose.

Read [references/script-rules.md](references/script-rules.md) first.

If the script touches authentication, session state, credentials, or tokens, discover and pair the repository's auth/session skill when available. If it changes automation code paths, pair it with the repository's matching automation skill. Do not require project-specific companion names.

## Workflow

1. Identify the script's entry point, callers, documentation, CI usage, runtime, supported operating systems, and existing tests before editing.
2. Confirm whether the script should wrap existing helpers, fixtures, clients, or parsers. Reuse those boundaries instead of duplicating domain or authentication logic.
3. Define the script contract explicitly: positional arguments, options, environment variables, files, stdin, stdout, stderr, interactivity, exit codes, and side effects.
4. Keep side effects narrow, visible, idempotent where practical, and safe to rerun. Resolve paths and configuration through repository-standard helpers.
5. Preserve existing flags, output formats, exit behavior, and invocation patterns unless the requested change intentionally updates the contract. Document intentional compatibility changes.
6. Add or update the smallest tests that prove the contract. Test pure helper logic directly and launch the script as a subprocess only when process boundaries, argument parsing, streams, or exit codes are part of the behavior.
7. Run focused checks, then affected dependents and repository-required validation. Review output, generated files, local state, secrets, and the final diff.

## Rules

- Prefer wrapping existing logic over reimplementing parsing, authentication, session, path, or domain rules inside a script.
- Keep scripts small, deterministic, explicit about failure, and clear about whether they are interactive or non-interactive.
- Treat stdout, stderr, exit codes, prompts, output formats, and file changes as part of the public script contract when callers may depend on them.
- Do not mix interactive and non-interactive behavior without a clear mode, prompt, or documented prerequisite.
- Do not expose credentials, tokens, cookies, personal data, private URLs, or secret environment values in logs, errors, examples, or committed fixtures.
- Resolve relative paths from the documented project or invocation root, and avoid silently writing outside the intended workspace.
- Do not make destructive or state-changing actions the default without the repository's established confirmation, dry-run, or explicit-flag behavior.
- Preserve compatibility with existing repository usage patterns unless the user explicitly requests a breaking change.
- Keep retries, timeouts, clocks, network calls, and external services configurable or isolated when they affect deterministic testing.
- Avoid unrelated refactors, broad dependency changes, or turning a small utility into a new framework.
