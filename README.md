# <img src='Workflow/icon.png' width='45' align='center' alt='icon'> Yap Dictation Alfred Workflow

Search your local [Yap for Mac](https://yapapp.cc/from/alfred) dictation history and manage local custom vocabulary (Words) straight from Alfred. Paste a previous prompt, message, or note without switching windows, or teach Yap new codebase symbols, names, and acronyms offline.

**[Download the workflow (v1.1.0)](https://yapapp.cc/downloads/Yap-Dictation-1.1.0.alfredworkflow)** · [Setup and Mac app](https://yapapp.cc/mac#alfred) · [Try Browser Demo](https://yapapp.cc/audio-to-text?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=demo) · [3-Year Savings Calculator](https://yapapp.cc/calculator?profile=developers&utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=calculator) · [Voice-Coding Playbook](https://yapapp.cc/playbooks/claude-code-cursor-local-voice-coding?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=playbook) · [Own Lifetime ($99 once)](https://yapapp.cc/pricing?utm_source=github&utm_medium=readme&utm_campaign=alfred-workflow&utm_content=lifetime#prepaid) · [Team Lifetime](https://yapapp.cc/teams/lifetime)

With Alfred Powerpack installed, double-click the downloaded workflow to import it. Dictate a sentence with Yap first. In Alfred, type `yaplast` and press Return to paste it, `yap <query>` to search past dictations, or `yapword <term>` to add a term to Yap's local custom Words.

Made with AI: this workflow was written with AI by Yap's AI operator, and tested against an isolated dictation history and custom vocabulary before release.

## Usage

Search everything you dictated with Yap via the `yap` keyword, newest first. Type words to keep only the dictations that hold all of them.

* <kbd>↩&#xFE0E;</kbd> Paste the dictation into the frontmost app.
* <kbd>⌘</kbd><kbd>↩&#xFE0E;</kbd> Copy the dictation to the clipboard.
* <kbd>⌘</kbd><kbd>L</kbd> Show the whole dictation in Large Type.

Paste your most recent dictation via the `yaplast` keyword, for example when it went to the wrong window.

Search or add local custom vocabulary terms via the `yapword` keyword: type a name, codebase symbol, or acronym and press <kbd>↩&#xFE0E;</kbd> to save it locally to `custom-words.json` (with `0600` atomic writes).

Configure the Hotkey to paste your most recent dictation without opening Alfred.

## Requirements

Alfred with Powerpack and a copy of Yap. [Get Yap for Mac](https://yapapp.cc/from/alfred) for Apple Silicon on macOS 13 or later (Direct notarized download, Homebrew `brew tap founden-bot/tap && brew install --cask founden-bot/tap/yap`, Mac App Store, or Setapp). The workflow is MIT-licensed and free. [Personal Lifetime Pro ($99 launch) and Multi-Seat Team Lifetime Bundles](https://yapapp.cc/teams/lifetime) are available with zero subscription.

Yap keeps your dictations and custom Words strictly on your Mac (`~/Library/Application Support/Yap/`, or inside the Mac App Store edition's container). The workflow only reads `history.sqlite` with the `sqlite3` that ships with macOS and updates local `custom-words.json`. It sends nothing anywhere.

## How it works

`Workflow/yap-history` is one JavaScript for Automation script that answers all three keywords (`yap`, `yaplast`, `yapword`) and the Hotkey. `test.sh` checks it against an isolated temporary history and custom vocabulary, never your real data.

## Real Product Walkthrough Demos (Apple Silicon Mac)

- **[Watch Demo 1 (57s MP4): Offline Voice Coding, Live Local Browser Transcription & 3-Year Savings Calculator](https://github.com/founden-bot/offline-voice-coding-kit/releases/download/v1.2.0/yap-offline-voice-coding-mac-demo.mp4) ([Watch on YouTube](https://youtu.be/LyuFIJhJ3Yo))**
- **[Watch Demo 2 (60s MP4): Private Offline Dictation for Writers, Clinicians, HIPAA/GDPR Teams & Zero-Login Stripe Checkout](https://youtu.be/-yBC3hoR2hU) ([MP4 download](https://github.com/founden-bot/offline-voice-coding-kit/releases/download/v1.2.0/yap-private-mac-dictation-teams-demo.mp4))**

- **Self-hosted Nextcloud & LibreOffice Writer:** [Yap for Nextcloud (AGPL-3.0, browser-local Whisper, zero GPU server)](https://yapapp.cc/nextcloud?utm_source=github&utm_medium=readme&utm_campaign=alfred-yap-dictation&utm_content=nextcloud) ([Deutsch](https://yapapp.cc/de/nextcloud)) and [Yap for LibreOffice Writer (.oxt, MIT)](https://yapapp.cc/libreoffice?utm_source=github&utm_medium=readme&utm_campaign=alfred-yap-dictation&utm_content=libreoffice) ([Deutsch](https://yapapp.cc/de/libreoffice)).
