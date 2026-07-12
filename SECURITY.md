# Security Policy

LearnPilot is an early-stage open source project. Security-sensitive areas include JWT authentication, user API key storage, database credentials, Docker deployment defaults, and AI provider configuration.

## Supported Versions

The `main` branch is the only actively maintained branch right now.

## Reporting a Vulnerability

Please do not publish real secrets, exploit details, user data, API keys, database passwords, or JWT secrets in public issues.

For now, open a minimal GitHub issue labeled as a security concern with a short impact summary and no sensitive details. The maintainer will coordinate the next steps from there.

## Maintainer Checklist

- Keep `.env` and local secrets out of Git.
- Prefer environment variables for deployment credentials.
- Review dependencies before releases.
- Mask API keys in the UI and API responses.
- Add automated security checks as the project matures.
