# Security

- Never read, inspect, search, modify, or expose `.env` and `.env.*` files without explicit user permission.
- `.env.example` and `.env.sample` may be used as configuration references, but must never contain real secrets.
- Never expose credentials, API keys, tokens, or other sensitive values in code, logs, or responses.

# Verification

- Follow the project's existing verification requirements.
- Never claim that checks passed without executing them.
- Report anything that remains unverified.
