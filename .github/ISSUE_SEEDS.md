# Suggested Initial Issues

These are starter issues for making the repository maintenance plan visible on GitHub. Copy each item into a GitHub Issue when you are ready to track it publicly.

## Security audit for auth and token handling

Labels: `maintenance`, `security`

Review JWT generation, token blacklist behavior, API key masking, localStorage usage, and deployment defaults. Document any risks and split concrete fixes into follow-up issues.

## Add CI coverage for backend and frontend builds

Labels: `maintenance`, `ci`

Keep GitHub Actions green for the Spring Boot package step and Vue production build. Add test execution once backend and frontend tests are introduced.

## Docker deployment hardening

Labels: `maintenance`, `docker`

Review Docker Compose defaults, environment variables, health checks, database initialization, and production notes. Ensure no real credentials are required in committed files.

## AI review feature improvements

Labels: `enhancement`, `ai`

Improve provider configuration, prompt quality, failure handling, and fallback behavior for non-VIP/basic summary mode.

## Add backend service tests

Labels: `enhancement`, `tests`

Add focused tests for plan, task, problem, review, auth, and AI configuration service behavior.

## Improve frontend empty, loading, and error states

Labels: `enhancement`, `frontend`

Audit dashboard, plan, problem, review, weekly report, AI settings, and VIP payment pages for missing empty/loading/error states.

