# PulseArena leader runbook

## Repository workflow

- Keep `main` deployable. All feature PRs target `main`.
- Pull the latest `main` and branch from it for each task using `feature/<task>`.
- Require a PR and passing CI on `main`. Do not push directly to `main`.
- The backend lead owns `.spy.yaml` changes. Regenerate client and server code after model changes and commit the generated changes together.
- Review the diff, run CI, check for secrets, and merge small PRs. Assign each blocker an owner before new features.
- Keep `config/passwords.yaml`, signing keys and tokens out of Git. Store production secrets in Serverpod Cloud.

Kickoff message to share with the team:

> Branch off main, use one branch per feature, and open PRs into main. The backend lead owns models. Pull before starting and push small changes often. Never push straight to main.

## Daily stand-up

Keep it under ten minutes. Each person shares what is done, what is blocked, and what is next. Review PRs, check the main build, assign blockers, and record the latest deploy and device test results.

## Deployment

1. From `pulsearena_server`, sign in with `scloud auth login` if needed. The existing project is linked in `scloud.yaml`.
2. Record the live URL and project ID in the README and submission note. Never record tokens or passwords.
3. Run `scloud deploy --wet-run` to check packaging, then `scloud deploy`. Check deployment logs and migration status.
4. Configure the Flutter client to use the live URL and run the smoke test below.
5. Keep a local fallback running with the Serverpod development tools. Verify the local database setup for the installed Serverpod version.

Official reference: https://docs.serverpod.dev/deployments/deploy-to-serverpod-cloud

## Release smoke test

Run after each milestone merge and cloud deploy. Use at least two physical devices with the same build, then repeat on venue Wi-Fi and a phone hotspot. Run the final pass with `flutter run --release` on supported devices.

| Check | Result | Owner / notes |
|---|---|---|
| Host creates a room and sees a code and QR | Pending | |
| A player joins by code or QR | Pending | |
| Joined players appear live in the lobby | Pending | |
| Question appears on all phones within about one second | Pending | |
| Answers update the leaderboard live | Pending | |
| Reactions update the host pulse meter | Pending | |
| Phone disconnects, reconnects and resyncs | Pending | |
| Late joiner sees the current state | Pending | |
| All checks pass on the cloud URL | Pending | |

Record the build commit, URL, device models, network, date and failures with each run. Use GitHub Issues labels `bug`, `blocker` and `polish`. Assign an owner to each issue.

## Demo readiness

- Freeze features before final testing. Announce the freeze time to the team.
- Charge phones, disable auto-lock and battery saver, and prepare a hotspot.
- Preload two questions. Assign a speaker and a phone operator.
- Record a complete successful run as a backup.
- Rehearse the pitch three times. Run a full dry run one hour before the demo and again immediately before it.
- Verify the repository link, cloud URL, project ID and README for submission.

Freeze message to share:

> Feature freeze at [time]. After this, focus on bug fixes and polish. Please flag blockers immediately.
