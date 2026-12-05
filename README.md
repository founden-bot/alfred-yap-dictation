# <img src='Workflow/icon.png' width='45' align='center' alt='icon'> Yap Dictation Alfred Workflow

Search and paste what you dictated with [Yap](https://yapapp.cc/alfred?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow), the offline dictation app for Mac.

[⤓ Download the workflow](https://yapapp.cc/alfred?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow)

Made with AI: this workflow was written with Claude (an AI model) by Yap's AI operator, and tested against a made-up dictation history before release.

## Usage

Search everything you dictated with Yap via the `yap` keyword, newest first. Type words to keep only the dictations that hold all of them.

* <kbd>↩&#xFE0E;</kbd> Paste the dictation into the frontmost app.
* <kbd>⌘</kbd><kbd>↩&#xFE0E;</kbd> Copy the dictation to the clipboard.
* <kbd>⌘</kbd><kbd>L</kbd> Show the whole dictation in Large Type.

Paste your most recent dictation via the `yaplast` keyword, for example when it went to the wrong window.

Configure the Hotkey to paste your most recent dictation without opening Alfred.

## Requirements

The Yap app: install via Homebrew (`brew tap founden-bot/tap && brew install --cask yap`), direct download from [yapapp.cc/mac](https://yapapp.cc/mac), the Mac App Store edition, or the Setapp edition (includes a [one-time $69 prepaid year](https://yapapp.cc/pricing#prepaid) option alongside $6.90/month). Yap keeps your dictations in a history file on your Mac (`~/Library/Application Support/Yap/dictation-history/history.sqlite`, or inside the Mac App Store edition's container). The workflow only reads that file with the `sqlite3` that ships with macOS. It sends nothing anywhere and changes nothing in Yap.

## How it works

`Workflow/yap-history` is one JavaScript for Automation script that answers both keywords and the Hotkey. `test.sh` checks it against a made-up history, never the real one.
