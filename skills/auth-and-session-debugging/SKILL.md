---
name: auth-and-session-debugging
description: Debug authentication, session reuse, stored auth state, token expiry, login redirects, and authenticated fixture failures in automated tests. Use with any identity provider, language, framework, or browser/API test client.
---

# Auth And Session Debugging

Use this skill when tests fail because login, session reuse, stored authentication, or protected-resource redirects are not behaving as expected. The folder name is retained for compatibility with existing project references; the workflow is provider- and framework-agnostic.

Read [references/auth-debugging.md](references/auth-debugging.md) first.

If the repository has matching automation, authentication, session, domain-rules, or browser skills, use them when available. Discover those skills rather than requiring project-specific skill names.

## Workflow

1. Determine whether the failure occurs at the public login entry point, identity-provider handoff, callback, stored-session loading, token validation, browser/API client setup, authenticated redirect, or protected-resource assertion.
2. Inspect the repository's documented auth configuration, environment names, storage-state path, fixtures, helpers, and refresh command before changing test code.
3. Reuse the existing authentication fixtures, request context, browser context, session middleware, and helpers before introducing new login logic.
4. Determine whether the root cause is stale or invalid session state, malformed storage, expired credentials, provider configuration, browser launch, callback routing, permission scope, environment mismatch, network failure, or post-login application behavior.
5. Validate the smallest layer that can distinguish the suspected causes, then confirm the full protected workflow.
6. Only after the auth path is understood should you change tests, helpers, page objects, clients, or configuration.

## Diagnostic layers

Check these layers in order, skipping only those the project does not use:

1. **Entry point:** The login URL, auth endpoint, or CLI starts in the expected environment.
2. **Provider handoff:** The configured identity provider, redirect URI, callback, state, nonce, and PKCE or equivalent flow complete as documented.
3. **Stored session:** The auth artifact exists, parses, is recent enough, and contains a valid session according to the repository's format.
4. **Client injection:** The browser context, API client, middleware, fixture, or dependency-injection setup actually loads the session.
5. **Protected access:** The test reaches the expected authenticated URL, API response, permission boundary, or authenticated UI marker.
6. **Application behavior:** The protected feature works after authentication, separating auth failure from a real product or test failure.

## Rules

- Use the project's documented identity provider and login flow. Do not invent email/password login, bypass MFA, weaken verification, or replace an approved provider with a shortcut.
- Prefer existing authenticated fixtures, session helpers, storage paths, client setup, and refresh commands over ad hoc login code.
- Treat session expiry, invalid storage, provider failure, client injection failure, permission denial, and post-login routing failure as separate failure modes.
- Validate both the redirect or protected response and a stable authenticated marker such as a documented page, endpoint, role, or permission boundary.
- Inspect configuration names and file metadata without printing credentials, tokens, cookies, storage JSON, authorization headers, or secret environment values.
- Do not delete or overwrite a previously working auth artifact without documented recovery steps or explicit user approval.
- Do not mask failures with force-clicks, arbitrary waits, broad retries, swallowed exceptions, or assertions that merely prove the login button was clicked.
- Keep test accounts, tenants, environments, roles, and permissions explicit. Do not silently switch identities or target production.
- If a refresh is needed, use the repository's auth-refresh workflow and explain any headed browser, MFA, device-code, VPN, or manual account-selection step before it begins.
- Report the smallest safe diagnostic detail that lets the user distinguish setup, identity-provider, session, permission, network, and application failures.
