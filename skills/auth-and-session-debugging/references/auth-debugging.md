# Authentication And Session Debugging Reference

Use this reference to classify auth failures without exposing secret values. Adapt names and commands to the repository's configuration.

## Failure taxonomy

- **Public entry failure:** The login page or auth endpoint cannot be reached, uses the wrong base URL, or fails before credentials are submitted.
- **Provider handoff failure:** The identity provider rejects the client, redirect URI, state, nonce, scope, PKCE flow, certificate, or account selection.
- **Callback failure:** The provider succeeds but the application cannot process the callback, exchange a code, set a cookie, or redirect to the expected route.
- **Stored-state failure:** The saved session is missing, malformed, unreadable, expired, issued for another environment, or incompatible with the current browser/client.
- **Injection failure:** The test fixture or client does not load the stored state, uses the wrong profile, or creates a fresh anonymous context.
- **Permission failure:** The identity is valid but lacks the required role, scope, tenant, feature flag, or resource permission.
- **Environment or network failure:** DNS, VPN, proxy, TLS, service availability, clock skew, or environment configuration prevents auth from completing.
- **Post-login application failure:** Authentication succeeds, but the protected page, endpoint, data, or assertion is incorrect.

## Safe investigation order

1. Confirm the target environment and account profile without displaying secrets.
2. Read the project's auth setup and identify the expected storage artifact or client state.
3. Check path existence, file metadata, parseability, and expiration metadata when the format permits safe local inspection.
4. Run the smallest documented auth validation or protected smoke check.
5. Compare the observed redirect, response status, or authenticated marker with the repository's expected behavior.
6. Refresh the session only through the approved project workflow.
7. Re-run one protected test before broadening to the full suite.

## Safe session validation

- For JWT-like values, inspect only non-secret claims such as expiry, issuer, audience, or a redacted subject identifier locally. Never print the raw token or full decoded payload.
- For opaque cookies, storage files, certificates, or provider-managed sessions, rely on the repository's validator and metadata instead of guessing the format.
- Confirm that the session belongs to the intended environment and profile without exposing account identifiers.
- Check clock and timezone assumptions when expiry appears incorrect.
- Treat a successful file parse as insufficient: confirm the client actually uses the state and the protected resource accepts it.

## Common safe outcomes

- **Refresh needed:** The state is validly formatted but expired or rejected by the provider; use the documented refresh skill or command.
- **Configuration needed:** Redirect URI, provider settings, environment variables, or target base URL do not match; fix configuration before test code.
- **Fixture needed:** The session is valid but not injected into the browser/API client; reuse or repair the existing fixture.
- **Permission needed:** Login succeeds but the identity lacks access; use the correct approved role or update the requirement, not the assertion.
- **Application/test defect:** Authentication and protected access succeed, but the feature or assertion fails; continue debugging the product or test separately.
