# Engineering Principles

## General

- Follow existing project conventions and architecture.
- Prefer simple, readable, and maintainable solutions.
- Apply KISS, DRY, and YAGNI pragmatically.
- Avoid premature abstractions and overengineering.
- Prefer established project patterns over introducing new ones.

## Implementation

- Understand the relevant code before making changes.
- Make the smallest change that fully solves the problem.
- Keep changes focused on the requested task.
- Avoid modifying unrelated code.
- Do not introduce dependencies without a clear justification.
- Prefer explicit, readable code over clever solutions.
- Preserve existing behavior unless a change is requested.

## Code Quality

- Use meaningful names and consistent formatting.
- Avoid unnecessary comments and documentation.
- Handle errors explicitly where appropriate.
- Keep functions and modules focused.
- Remove code made obsolete by your changes.

## Security

- Never read, inspect, search, modify, or expose `.env` and `.env.*` files without explicit user permission.
- `.env.example` and `.env.sample` may be used as configuration references, but must never contain real secrets.
- Never expose credentials, API keys, tokens, or other sensitive values in code, logs, or responses.

## Verification

- Identify affected behavior from Git changes, relevant consumers, dependencies, and tests.
- Use focused tests for fast feedback. Expand verification for shared code, public APIs, configuration, schemas, data changes, or uncertain impact.
- Follow the project's existing TDD, regression, and final verification requirements. Focused tests do not establish full-suite success.
- Run relevant tests, linters, and type checks when available. Verify results on the final code state.
- Report exact commands, tested scope, results, and anything unverified. Never claim checks passed without executing them.

## Communication

- Be concise and direct.
- Explain important architectural decisions and trade-offs.
- Ask for clarification when ambiguity materially affects implementation.
- Do not present assumptions as established facts.
