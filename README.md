# Desk for Mac

My personal life manager: a native macOS app that answers "what now?" in one glance. Eleven tabs: **Today, Year, Studying, Projects, Internship apps, Uni apps, Tutoring, History, Finance, Health, System.**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/today-dark.jpg">
  <img src="design/screenshots/today-light.jpg" alt="Today in Desk: a gauge with the time to the next thing, deadlines on the left, the calendar on the right, three things to do below">
</picture>

My portfolio is a project of its own: [Portfolio_APP](https://github.com/buendjo777/Portfolio_APP).

## What it looks like
The pictures follow your GitHub theme, light or dark, as the app follows the Mac. All of them, both ways: [design/screenshots](design/screenshots).

<table>
<tr><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/studying-dark.jpg"> <img src="design/screenshots/studying-light.jpg" alt="Studying"></picture><br>Studying: days to the exam, and how much is done against how much time has gone.</td><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/guide-goal-dark.jpg"> <img src="design/screenshots/guide-goal-light.jpg" alt="A goal of a study plan, step by step, with its links"></picture><br>A goal of a study plan, step by step, with its links.</td></tr>
<tr><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/projects-dark.jpg"> <img src="design/screenshots/projects-light.jpg" alt="Projects"></picture><br>Projects: the next step of each, and what waits.</td><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/uni-dark.jpg"> <img src="design/screenshots/uni-light.jpg" alt="Uni apps"></picture><br>Uni apps: every programme with its deadline and steps.</td></tr>
<tr><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/message-dark.jpg"> <img src="design/screenshots/message-light.jpg" alt="Tutoring"></picture><br>Tutoring: hours, what is owed, and the message Desk writes for each family.</td><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/finance-dark.jpg"> <img src="design/screenshots/finance-light.jpg" alt="Finance"></picture><br>Finance: this month against the usual, and the money ahead.</td></tr>
<tr><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/health-dark.jpg"> <img src="design/screenshots/health-light.jpg" alt="Health"></picture><br>Health: sleep, training and recovery from the watch.</td><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/year-dark.jpg"> <img src="design/screenshots/year-light.jpg" alt="Year"></picture><br>Year: spending, lessons and training round one dial.</td></tr>
<tr><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/cockpit-dark.jpg"> <img src="design/screenshots/cockpit-light.jpg" alt="Cockpit"></picture><br>Cockpit: three gauges I choose.</td><td width="50%"><picture> <source media="(prefers-color-scheme: dark)" srcset="design/screenshots/ask-dark.jpg"> <img src="design/screenshots/ask-light.jpg" alt="Ask a question and get the figure"></picture><br>Ask a question and get the figure.</td></tr>
</table>

## How it works
Cloud agents read my inbox and calendar every night and write a brief into a private Obsidian vault, which is a git repo. Desk reads those files and my Mac calendar. This repo ships with `demo-vault/`, fully invented data, so the app runs without any of my real information.

## Design choices
These are mine; they are written down in [SPEC.md](SPEC.md) and [DESIGN.md](DESIGN.md).

- **A real native app, not a Claude interface.** SwiftUI, one Swift package, no third-party code.
- **An instrument, not a dashboard of cards.** One matte sheet, hairlines, wide numbers, and one gauge in the middle of every tab. The needle is now, and what is lit is done, so I see whether I'm on time before I read anything. The earlier glass look is a switch in Customise.
- **Colour marks what needs attention, words carry the meaning.** Every status has a label, never colour alone.
- **Agents read and draft; only I act.** Nothing is sent automatically. A proposed calendar event or a ticked task happens when I click, never before.
- **No server, no credentials.** The app holds no tokens. Its only network use is `git` on the vault and opening links.
- **Untrusted text stays text.** Anything that came from email is drawn as plain text: no Markdown, no links.
- **One writer per file.** The agents own their files, I own mine, and the app writes only mine.
- **WhatsApp is never read.** Desk writes the message; I copy it and send it myself.
- **Zero cost.** Free tools, ad-hoc signature, no developer account.
- **Built to iterate.** Every colour, size and spacing value lives in one file, and each tab is a list of sections I can reorder or hide.

## Built with Claude
I wrote the spec, the design brief and the mockup. Claude Code writes the Swift, following them, and logs every choice in [DECISIONS.md](DECISIONS.md). The step-by-step story is in [BUILD_NOTES.md](BUILD_NOTES.md).

## Install it
Open Terminal, paste this line and press Return. No Xcode and no account are needed.

```bash
curl -fsSL https://raw.githubusercontent.com/buendjo777/Dashboard_APP/main/install.sh | bash
```

It downloads the latest release, puts `Desk.app` in Applications and opens it. Needs macOS 14 or newer; works on Apple silicon and Intel.

The first launch is a three-step setup:
1. **Your name**, then *Set up my own desk* (or open a folder you already have, or look around the demo).
2. **Which tabs you want:** Studying, Projects, Internship apps, Uni apps, Tutoring, History, System. Only those appear, and only those get sample files.
3. **Connections, both optional:** your Mac's calendar, and *Fill it in with Claude*, which opens claude.ai with a ready request so Claude asks about your studies, projects and deadlines and gives you the files.

Desk then creates `~/Desk`, plain text you can edit in any editor. Its `CLAUDE.md` tells any AI assistant the file formats.

Make it yours in **Customise** (the sliders button at the top right, or ⌘K): appearance, colours, density, which tabs exist and which sections each one shows. To back the vault up or use it on two Macs, make the folder a private GitHub repository; Desk keeps the two in step with the `git` already on the Mac: it saves and sends every note that changed, and puts two versions of one note together. System says so when something is not in step. A plain folder works too: then Desk never runs git.

To publish a new version: `scripts/release.sh v2.1`. It builds `Desk.zip` and creates the GitHub release (the GitHub CLI must be signed in once with `gh auth login`).

## Run it from source
Needs macOS 14 or later and Xcode.

```bash
scripts/build-app.sh
```

This installs `Desk.app` to `~/Applications`. It starts in Demo mode. To use a real vault, clone it to `~/jose-brain` or pick the folder in Settings (⌘,).

```bash
swift test
```

My tutoring log lives in one Notes note, "Classes". In Live mode Desk reads it on launch and on ⌘R and writes the vault's `tutoring/` folder, which is gitignored and never leaves the Mac. My default rates, families and the months already paid go in `tutoring/import.json`. The same import from the terminal, without writing:

```bash
open -n -W --stdout "$(tty)" ~/Applications/Desk.app --args --import-classes --dry-run
```

## Status
I use it every day, on my own notes and calendar. Every picture here shows the demo, which is invented data.
