# Manual Test Case Conventions

Use the repository's existing manual-test template when one exists. The following fields are a portable baseline, not a replacement for a project-specific schema.

## Recommended fields

| Field | Purpose |
|---|---|
| ID | Stable identifier when the project uses test-case IDs |
| Title | Behavior-focused name |
| Feature or requirement | Traceability to the source behavior |
| Priority or risk | Why the case matters |
| Preconditions | Required account, role, environment, state, or setup |
| Test data | Inputs and records needed, without secrets or personal data |
| Steps | Numbered actions written so another tester can repeat them |
| Expected result | Observable result for each important step or the final outcome |
| Cleanup | State reset or records to remove |
| Automation reference | Automated test path or issue when applicable |

## Rules

- Name cases after the behavior or outcome, not only a button or screen.
- Keep steps atomic, observable, and ordered.
- State the role, environment, data, and feature flags that affect the result.
- Cover happy path, validation, permissions, empty/error states, and important boundaries when required by the source behavior.
- Avoid exact live-data inventories unless the dataset itself is the contract.
- Use placeholders for credentials and sensitive values.
- Keep expected results testable and distinguish them from implementation assumptions.
