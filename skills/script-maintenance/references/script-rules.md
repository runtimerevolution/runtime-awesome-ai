# Script Maintenance Rules

Use this reference to define a script contract and keep changes safe, testable, and compatible with existing callers.

## Establish the contract

Inspect the script, its callers, documentation, CI jobs, package or task definitions, and existing tests. Record:

| Surface | Questions |
| --- | --- |
| Invocation | What runtime, working directory, arguments, flags, and stdin are supported? |
| Configuration | Which environment variables, config files, defaults, and precedence rules apply? |
| Output | Which stdout is user-facing or machine-readable, and which diagnostics belong on stderr? |
| Exit behavior | Which conditions return success, expected no-op, usage error, dependency failure, or operational failure? |
| Files and state | What does the script read, create, update, delete, cache, or persist? |
| Interactivity | Does it prompt, open a browser, require a human, or support a non-interactive mode? |
| Compatibility | Which existing commands, automation jobs, output consumers, or paths must continue to work? |

If the repository has not defined a surface, follow its neighboring scripts and document the assumption rather than silently inventing a new convention.

## Reuse and boundaries

Trace the script's helper calls before adding logic. Keep parsing, authentication, session handling, API access, path resolution, and domain rules in existing shared modules when they exist. A script should coordinate those boundaries and translate their result into a clear CLI contract.

Add a new helper only when it owns a reusable, independently testable behavior. Keep process-specific concerns—argument parsing, stream output, exit mapping, and signal handling—at the script boundary.

## Side-effect safety

- Resolve and validate target paths before writing or removing anything.
- Keep writes, network calls, browser launches, credential refreshes, and external mutations explicit.
- Prefer idempotent operations and safe retries; do not retry non-idempotent actions without a documented policy.
- Preserve temporary resources and cleanup behavior on success, expected failure, and interruption.
- Avoid logging secret values, full tokens, cookies, authorization headers, private payloads, or unnecessary personal data.
- Make dry-run, confirmation, or explicit opt-in behavior follow repository conventions for potentially destructive actions.

## Testing strategy

Choose the narrowest level that proves the behavior:

1. Test pure parsing, formatting, validation, and branching directly.
2. Use fakes or injected dependencies for filesystem, environment, clock, network, browser, and authentication boundaries.
3. Test the script process itself when argument parsing, subprocess behavior, stdout/stderr, exit codes, signals, prompts, or path resolution are contractual.
4. Use a temporary directory or isolated state for file and cache behavior.
5. Add an integration test only when composition with the real dependency is the behavior under change.

Cover representative success, expected no-op, invalid input, missing configuration, dependency failure, cleanup, and rerun behavior when applicable. Keep fake payloads and environment values minimal.

## Output and error behavior

Keep normal output stable when callers may parse it. Send diagnostics to stderr according to repository convention and avoid mixing logs into machine-readable stdout. Return nonzero exit codes for failures that should fail automation, and preserve the project's convention for usage errors, expected absence, cancellation, and interactive interruption.

Do not catch every exception merely to print a friendly message. Catch errors at the boundary where the script can add useful context while preserving enough information for diagnosis.

## Completion review

Before reporting a script change complete, confirm:

- Existing helpers and invocation patterns were reused or compatibility changes are documented.
- Inputs, configuration, streams, exit codes, prompts, and side effects are explicit.
- Sensitive values and unintended paths are protected.
- Focused tests cover the changed contract and important failure paths.
- Temporary files, generated output, local state, and unrelated refactors are absent from the diff.
