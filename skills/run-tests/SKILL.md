---
name: run-tests
description: Run the repository's automated test suite or a requested subset using its documented test runner, commands, filters, and environment. Use for full suites, files, tests, tags, browser modes, debugging runs, and accurate result reporting in any project.
---

# Run Tests

Use this skill when the user asks to run, execute, rerun, or diagnose automated tests. Support unit, integration, API, UI, end-to-end, regression, contract, snapshot, performance, and acceptance tests in any language or framework.

Do not assume Python, pytest, Playwright, a fixed test directory, a package manager, or a command-line flag. Discover the repository's documented test workflow first and preserve the user's requested scope and options.

## Usage examples

Interpret requests such as:

- `/run-tests` - run the repository's default test suite.
- `/run-tests smoke` - run the repository's documented smoke suite or matching tag.
- `/run-tests path/to/test-file.ext` - run one test file.
- `/run-tests path/to/test-file.ext::test_name` - run one test or scenario when the runner supports that syntax.
- `/run-tests -k "navigation"` - pass a documented name filter to the runner.
- `/run-tests --headed` - use an interactive browser mode when the project supports it.
- `/run-tests --trace` - enable the repository's documented trace or diagnostic artifact mode when available.

Treat these as intent examples, not universal commands. Translate them to the project's runner and report the translated command before execution when the mapping is non-obvious.

## Workflow

### 1. Discover the test workflow

Inspect the repository root and the relevant workspace or package when the repository is a monorepo. Look for:

- README and contribution instructions.
- Package scripts and manifests such as `package.json`, `pyproject.toml`, `tox.ini`, `noxfile`, `Makefile`, `justfile`, `pom.xml`, `build.gradle`, `go.mod`, `Cargo.toml`, or equivalent files.
- Test runner configuration, CI workflows, task definitions, and environment setup.
- Existing test commands and neighboring tests that reveal suite, tag, file, or test-name conventions.

Record the selected workflow:

| Item | Value |
|---|---|
| Working directory | `<repository or package root>` |
| Test runner | `<runner and version/configuration>` |
| Default command | `<documented project-native command>` |
| Requested scope | `<all, suite, file, test, tag, or filter>` |
| Required environment | `<dependencies, services, credentials, browser, database, etc.>` |

If the repository exposes multiple plausible runners or package roots, ask which one to use rather than silently running a broad or unrelated suite.

### 2. Translate the user's arguments safely

Parse the user's arguments into scope and runner options:

- Preserve an explicit file, test name, tag, marker, project, browser, shard, filter, retry, or verbosity option.
- Use the repository's documented syntax for selecting suites and tests.
- Translate friendly words such as `smoke`, `e2e`, `api`, or `unit` to the repository's actual directory, tag, project, or script.
- Use an interactive/headed mode only when the framework and project support it; do not invent `--headed` or equivalent flags.
- Do not add verbosity, retries, parallelism, timeouts, tracing, or other options unless documented, requested, or required for diagnosis.
- Pass user-provided values as arguments, not interpolated shell code. Treat paths and filters as data.

If an argument is ambiguous or unsupported, explain the mapping and ask before running a materially different command.

### 3. Run safe preflight checks

Before execution:

- Confirm the working directory and the exact command.
- Check that required dependencies, virtual environments, browsers, services, databases, and environment variables are available when this can be done safely.
- Confirm whether tests may mutate shared or external data. Ask before running a destructive or production-targeting suite when the user has not clearly authorized it.
- Do not print, request, or expose credentials, tokens, cookies, storage state, or secret environment values.
- If authentication is missing or expired, report it and offer the repository's auth-refresh workflow; do not silently perform an interactive login or change credentials.
- Warn when a headed or interactive run will open a window or wait for user input.

Do not block a test run on a speculative preflight check. Use the project's own setup and fail-fast behavior when that is the documented convention.

### 4. Execute from the project root

Run the selected command from the recorded project or package root. Show the user what will run, including the scope and important options. Preserve the command's exit status and capture the runner output needed for diagnosis.

Do not hide failures by piping output through a command that changes the exit code. If output must be captured, use a repository-supported reporter or a shell mechanism that preserves the original status.

### 5. Handle diagnostic artifacts deliberately

Enable traces, screenshots, videos, logs, reports, coverage, or verbose diagnostics only when requested, required by the repository, or useful for a failure investigation.

- Discover the runner's actual option and output directory before using it.
- For browser tests, use the project's trace/video/screenshot conventions; do not assume a specific Playwright flag.
- Treat traces, screenshots, logs, reports, dumps, and storage files as potentially sensitive because they can contain credentials, personal data, URLs, or tokens.
- Do not commit, upload, or paste sensitive artifacts. Report their local paths and explain how the project expects them to be viewed.
- If artifacts were generated outside the requested scope, leave them untouched unless the user asks for cleanup.

### 6. Report results accurately

Report:

- The exact command, working directory, and requested scope.
- Pass, fail, skip, pending, xfail, error, or interrupted counts when the runner provides them.
- Duration and relevant environment or browser/project variants.
- The first actionable failure and its file/test location.
- Generated diagnostic artifact paths, without exposing their contents.
- Whether the failure is a test assertion, test-collection problem, configuration error, dependency issue, environment/authentication failure, infrastructure failure, or interruption.
- The next useful step, such as running one failed test, refreshing auth, starting a service, installing a dependency, or enabling a targeted diagnostic mode.

If the process exits nonzero but no test ran, do not describe it as a failed test; report it as a setup, collection, command, or infrastructure failure.

### 7. Rerun and diagnose failures proportionally

- Rerun the same command when the user asks, when confirming a suspected transient failure, or when the repository's workflow requires it.
- For a flaky test, prefer the project's documented retry, trace, logging, or isolation mode. Do not change the test or weaken assertions merely to make a rerun pass.
- Narrow to the first failing test or smallest relevant suite before broad reruns when that improves diagnosis.
- Separate reproducible failures from intermittent failures and record the commands used for each attempt.

## Runner adaptation examples

Use only the pattern that matches the detected project:

| Project signal | Possible native command shape |
|---|---|
| npm script | `npm run test -- <project-supported-args>` |
| Python task or pytest project | `<project-python> -m pytest <project-supported-args>` |
| Playwright package script | `npm run test -- <project-supported-args>` or the documented Playwright command |
| Maven or Gradle project | The repository's documented Maven/Gradle test task |
| Go module | The repository's documented `go test` command |
| Rust project | The repository's documented `cargo test` command |
| Make, Just, or other task runner | The relevant task with supported forwarded arguments |

These are examples only. Prefer a documented project script because it usually supplies the correct environment, fixtures, reporters, and setup.

## Completion checklist

- [ ] The correct project or package root was selected.
- [ ] The runner and command came from repository evidence or were clearly explained.
- [ ] The user's requested scope and options were preserved.
- [ ] Authentication, secrets, destructive behavior, and interactive prompts were handled safely.
- [ ] Results distinguish test failures from setup, collection, environment, and infrastructure failures.
- [ ] Diagnostic artifacts are reported without exposing sensitive contents.
- [ ] No test code or configuration was changed unless the user explicitly requested a fix.
