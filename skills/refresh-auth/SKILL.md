---
name: refresh-auth
description: Refresh an expired or invalid test authentication session using the repository's documented login flow, storage format, and validation command. Use when tests fail because authentication is stale, missing, redirected, or explicitly needs to be renewed.
---

# Refresh Authentication

Use this skill when automated tests need a fresh authentication session. Support browser-based login, SSO, OIDC, SAML, API tokens, service accounts, CLI authentication, and other repository-defined mechanisms. Do not assume Google, a specific identity provider, Python, Playwright, or a particular storage filename.

Never print, copy, commit, or expose credentials, cookies, tokens, storage state, or secret environment values. Treat authentication artifacts as sensitive even when they are stored in a test-only directory.

## When to use

Use this skill when:

- Tests fail with an authentication redirect, unauthorized response, missing session, or login page.
- A documented auth or storage artifact is expired, missing, invalid, or corrupted.
- The user explicitly asks to refresh or force a new test login session.
- The project changed its login provider, test account, auth configuration, or session format.

## Workflow

### 1. Discover the repository's auth workflow

Inspect project documentation and configuration before running a command:

- `README`, `CONTRIBUTING`, test setup documentation, and environment instructions.
- Package scripts, task runners, Makefiles, CI workflows, and auth-related scripts.
- Test configuration, fixtures, hooks, global setup, browser context configuration, and API clients.
- Auth-related paths such as `.auth/`, `auth/`, `storage/`, `fixtures/`, `session/`, or project-specific locations.
- Ignore rules and repository guidance to confirm that the auth artifact is local-only.

Search for terms such as `auth`, `login`, `storageState`, `storage_state`, `session`, `token`, `SSO`, `OIDC`, `SAML`, `globalSetup`, and `setup`. Use the command and path the repository actually documents. Do not invent a refresh script, storage filename, or other project-specific command.

Record:

| Item | Value |
|---|---|
| Refresh command | `<project-native command>` |
| Auth provider or method | `<SSO, OIDC, API token, etc.>` |
| Output artifact | `<path, without reading its secret contents>` |
| Validation command | `<project-native check, if available>` |
| Interactive requirement | `<headed browser, device code, CLI prompt, or none>` |

If no refresh workflow can be found, stop and tell the user what documentation, script, or configuration is missing. Ask before designing a new login flow.

### 2. Confirm the safe execution context

Before starting authentication:

- Confirm the repository, environment, target account, and test tenant are correct.
- Confirm the refresh command will use a test or approved account, not an unintended production identity.
- Check that the output artifact is ignored or otherwise protected from commit.
- Make sure required credentials are available through the repository's documented secret mechanism; never ask the user to paste secrets into chat.
- Explain whether a visible browser, device-code prompt, MFA, account selection, VPN, or other interactive step is expected.
- Ask for confirmation before opening an external login flow if the user did not explicitly request the refresh.

### 3. Run the project-native refresh command

Run the documented command using the repository's package manager, virtual environment, task runner, or wrapper script. Prefer a headed or interactive mode when the login provider requires a human, and tell the user exactly what to do:

> An authentication window or prompt will open. Complete the approved login and any MFA or account-selection steps. The repository's local authentication artifact will be refreshed automatically. Do not paste credentials or token values into this conversation.

Do not bypass MFA, weaken verification, save credentials in source files, or switch to an unapproved account. If the flow opens the wrong provider or environment, stop and report it.

### 4. Verify the refreshed artifact safely

After the command completes, verify without exposing secret contents:

- The documented artifact exists at the expected path.
- Its modification time changed during this run when a refresh was expected.
- Its file type and basic structure are valid according to the repository's auth format.
- A project-provided auth check, smoke test, or protected-page/API check succeeds when available.
- The artifact remains ignored or local-only.

If the artifact contains a JWT, decode only non-secret claims locally when needed, such as expiry, issuer, audience, or subject identifier. Report a timestamp or a redacted status, never the raw token or full payload. For opaque cookies or storage state, rely on the repository's validation command and file metadata rather than guessing its contents.

### 5. Handle failure safely

If refresh fails:

- Report the command, provider stage, and non-sensitive error without printing credentials, URLs containing secrets, cookies, or tokens.
- Distinguish login failure, MFA/account-selection failure, missing dependency, expired configuration, network/VPN issue, invalid storage format, and application redirect failure.
- Do not delete a previous working auth artifact unless the repository explicitly documents that recovery step or the user approves it.
- Do not retry indefinitely. Ask for the missing decision or prerequisite.

## Project adaptation rules

- Use the project's language and command conventions; `python`, `python3`, `py`, npm scripts, package runners, and task commands are not interchangeable assumptions.
- Support any browser automation library or test client, not only Playwright.
- Support any identity provider or authentication mechanism documented by the project.
- Respect the project's documented storage path and format; do not normalize it to a guessed filename.
- Prefer a repository-provided validation test over ad hoc token parsing.
- If multiple auth profiles or environments exist, identify which one was refreshed and do not overwrite another profile.

## Completion report

Report:

- Which documented refresh command was run.
- Which provider or interactive flow was used.
- Whether the local artifact was created or updated, identified by path only.
- Which safe validation check passed, including expiry status only when it can be reported without secrets.
- Any remaining login, environment, permission, or network limitation.

Never include credentials, token values, cookie values, storage-state JSON, secret environment variables, or sensitive account identifiers in the report.
