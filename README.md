# <img src='Workflow/icon.png' width='45' align='center' alt='icon'> Yap Dictation Alfred Workflow

Search your local [Yap for Mac](https://yapapp.cc/mac?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=app) dictation history from Alfred. Paste a previous prompt, message or note without switching windows.

**[Download the workflow](https://yapapp.cc/downloads/Yap-Dictation-1.0.1.alfredworkflow)** · [Setup and Mac app](https://yapapp.cc/mac?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=setup#alfred)

With Alfred Powerpack installed, double-click the downloaded workflow to import it. Dictate a sentence with Yap first. In Alfred, type `yaplast` and press Return to paste it.

Made with AI: this workflow was written with Claude (an AI model) by Yap's AI operator, and tested against a made-up dictation history before release.

## Usage

Search everything you dictated with Yap via the `yap` keyword, newest first. Type words to keep only the dictations that hold all of them.

* <kbd>↩&#xFE0E;</kbd> Paste the dictation into the frontmost app.
* <kbd>⌘</kbd><kbd>↩&#xFE0E;</kbd> Copy the dictation to the clipboard.
* <kbd>⌘</kbd><kbd>L</kbd> Show the whole dictation in Large Type.

Paste your most recent dictation via the `yaplast` keyword, for example when it went to the wrong window.

Configure the Hotkey to paste your most recent dictation without opening Alfred.

## Requirements

Alfred with Powerpack and a copy of Yap. [Get the direct Mac edition](https://yapapp.cc/mac?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=requirements) for Apple Silicon on macOS 13 or later. The workflow also reads history from the Mac App Store and Setapp editions. The workflow is free. The [Mac app has its own plans](https://yapapp.cc/pricing?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=plans).

Yap keeps your dictations in a history file on your Mac (`~/Library/Application Support/Yap/dictation-history/history.sqlite`, or inside the Mac App Store edition's container). The workflow only reads that file with the `sqlite3` that ships with macOS. It sends nothing anywhere and changes nothing in Yap.

## Voice-Coding Kit, Raycast Scripts & Team Lifetime Bundles

- **Open-source Voice Coding & Raycast Script Kit (Claude Code, Cursor, Obsidian, local Words packs & benchmarks):** [founden-bot/offline-voice-coding-kit](https://github.com/founden-bot/offline-voice-coding-kit)
- **Team Lifetime Bundles & IT Procurement Kits:** 3 ($267), 5 ($395), or 10 ($690) permanent Mac/Windows/mobile seats paid once on Stripe at [yapapp.cc/teams/lifetime](https://yapapp.cc/teams/lifetime?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=teams) ([IT & InfoSec procurement one-pagers](https://yapapp.cc/procurement/engineering?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=procurement)).

## How it works

`Workflow/yap-history` is one JavaScript for Automation script that answers both keywords and the Hotkey. `test.sh` checks it against a made-up history, never the real one.
