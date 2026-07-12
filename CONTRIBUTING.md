# Contributing to LearnPilot

Thanks for your interest in LearnPilot. This project is an early-stage open source AI education tool for building a deployable, extensible learning loop around plans, tasks, problem records, reviews, reports, and AI feedback.

## Ways to Contribute

- Improve setup, Docker deployment, and troubleshooting documentation.
- Add or refine backend APIs for plans, tasks, problems, reviews, reports, and AI configuration.
- Improve frontend usability, accessibility, and responsive behavior.
- Add tests for service logic, mapper behavior, and key user workflows.
- Review security risks around authentication, API keys, user data, and deployment defaults.
- Report reproducible bugs with environment details and screenshots where useful.

## Development Setup

1. Fork and clone the repository.
2. Copy `.env.example` to `.env` and fill in local-only values.
3. Start dependencies with Docker or your local MySQL and Redis.
4. Run the backend from `learnpilot-backend`.
5. Run the frontend from `learnpilot-frontend`.

See `README.md` for the full setup flow.

## Pull Requests

- Keep pull requests focused on one bug fix or feature.
- Describe the problem, the approach, and how you tested the change.
- Include screenshots or short clips for UI changes.
- Do not commit secrets, personal API keys, `.env`, `node_modules`, build outputs, IDE folders, or generated temporary files.
- Update documentation when behavior, setup, configuration, or API contracts change.

## Issues

When opening an issue, please include:

- What you expected to happen.
- What actually happened.
- Steps to reproduce.
- Relevant logs, screenshots, request payloads, or browser console errors.
- Your environment: OS, Java, Node.js, Docker, MySQL, Redis, and browser versions.

## Security

Please do not publish real secrets, API keys, database passwords, JWT secrets, or user data in public issues. If you find a sensitive security problem, open a minimal issue without exploit details and mark it as a security concern so maintainers can coordinate privately.

## Maintainer Focus

Current maintenance priorities are listed in `ROADMAP.md`. Early contributions that improve reliability, setup clarity, automated checks, and safe defaults are especially welcome.
