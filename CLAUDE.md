# Dashboard_APP — instructions for Claude

**Desk for Mac** is a native SwiftUI app Jose uses every day. It is built; work is now small changes, not a first build. His portfolio (the About Jose app and website) is a project of its own, `Portfolio_APP`: never add it back here.

## Read what the task needs
- `DESIGN.md`: how Desk looks.
- `DECISIONS.md`: why things are the way they are. Search it before changing something; do not reopen a row unless Jose does. Add a row for each new choice.
- `SPEC.md`: the data contract. Where it disagrees with a later decision, the decision wins.
- `demo-vault/`: the invented data the snapshots and tests use.

## How to work
- Change only what was asked. Ask before a design decision that has a reason behind it.
- Keep the folder out of iCloud (`~/Documents`): git and builds hang there.
- Two sessions may work at once: one per branch and per set of files.
- Keep the build warning-free and the tests green (`swift build`, `swift test`). Compare snapshots in light and dark.
- Commit per change with a clear message. A release is `scripts/release.sh v2.1`, only when Jose says so.

## Never
- Store or ask for tokens or passwords. No network calls beyond `git` and opening links.
- Render email-derived text as Markdown or HTML: use `Text(verbatim:)`.
- Read, scrape, open or automate WhatsApp. Desk writes a message to copy.
- Put attendees, notes, links or locations from email into a calendar event.
- Write to `agent/` in any vault, or to disk in Demo mode.
- Commit real personal data. That covers tests, comments, commit messages and pictures too: names, schools, exam dates, banks, e-mail addresses. `demo-vault/` is invented data only. Commit with the GitHub no-reply address.
- Add third-party Swift packages.

## Done means
- Built, tests green, snapshots checked in light and dark, `DESIGN.md` and `DECISIONS.md` up to date.
- `scripts/build-app.sh` installs `Desk.app` to `~/Applications`, and it launches from the Dock.
