# LearnPilot Roadmap

LearnPilot is an early-stage open source AI education tool. The near-term goal is to turn the project from a personal full-stack application into a maintainable template that algorithm learners and student developers can deploy, study, and extend.

## Current Focus

- Keep setup reproducible with Docker Compose and clear local development docs.
- Remove unsafe repository defaults such as committed dependencies and hardcoded credentials.
- Improve README screenshots, feature descriptions, and deployment guidance.
- Track security-sensitive areas around JWT auth, API key storage, and environment configuration.
- Add focused tests for backend service logic and frontend user flows.

## Planned Work

- Add GitHub Actions for backend build, frontend build, and dependency checks.
- Add issue templates for bug reports, feature requests, and security maintenance tasks.
- Add backend tests for auth, plan/task/problem/review flows, and AI fallback behavior.
- Add frontend checks for routing, API error handling, and core pages.
- Improve Docker deployment defaults and production configuration notes.
- Expand AI review features with clearer prompts, configurable providers, and safer key handling.
- Add exportable weekly reports for learning progress summaries.

## Good First Issues

- Add backend unit tests for plan and task services.
- Add frontend empty/error/loading states for dashboard and report pages.
- Improve deployment troubleshooting docs for MySQL, Redis, and Vite proxy issues.
- Add `.github/ISSUE_TEMPLATE` files for bugs, features, and maintenance tasks.
- Review README commands on Windows, macOS, and Linux.

## Maintenance Positioning

This repository is not claiming broad adoption yet. It is maintained as an early open source project with clear educational value: a deployable, full-stack AI study system that others can learn from, run locally, and adapt for their own algorithm-learning workflows.
