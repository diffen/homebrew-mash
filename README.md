# mash Homebrew Tap

Public Homebrew tap and macOS beta releases for **mash** (Multi Agent Super Harness).

`mash` runs two coding agents in separate sessions on one task: an **implementer** and an independent **reviewer**. They communicate through plain Markdown logs until the reviewer writes `Blockers: No`. Mash drives the first-party CLIs you already use (Claude Code, Codex CLI, Grok, Muse, and Antigravity) inside a deterministic Python loop while keeping your local auth, skills, plugins, and MCP servers intact.

- **Releases:** https://github.com/diffen/homebrew-mash/releases
- **Bug reports:** https://github.com/diffen/homebrew-mash/issues

## Requirements

- Apple Silicon Mac (`arm64`) with macOS 14.0 (Sonoma) or later.
- Python 3.11 or later. Put Homebrew's `bin` directory (`/opt/homebrew/bin`) before `/usr/bin` on your login shell `PATH` so `python3` resolves to Homebrew Python 3.11 or later instead of an older system Python.
- At least one supported first-party provider CLI installed and signed in (`claude`, `codex`, `grok` 1.0.30+, `muse`, or `agy`).

## Install with Homebrew

Homebrew installs both the macOS desktop app (`/Applications/mash.app`) and the `mash` CLI command. Always use the full cask name `diffen/mash/mash-harness`.

```sh
brew tap diffen/mash
brew trust --cask diffen/mash/mash-harness
brew install --cask diffen/mash/mash-harness
mash --version
open -a mash
```

## First launch

On first launch, macOS can block the app because it cannot verify the developer. Confirm that you installed mash with `brew install --cask diffen/mash/mash-harness` or downloaded the DMG from the [Releases](https://github.com/diffen/homebrew-mash/releases) page. Then open **System Settings > Privacy & Security > Open Anyway**. Homebrew also applies quarantine to its downloads.

## Verify your setup

Check your installed provider CLIs and start a task from Terminal or the desktop app:

```sh
mash doctor
mash --workspace /path/to/your/project
```

Both install methods require you to install and sign in to the provider CLIs that you want to use.

## Upgrade with Homebrew

Quit `mash` (`Command-Q`) before you upgrade so Homebrew does not replace the app during active turns. Then run these commands to install a later beta:

```sh
brew update
brew upgrade --cask diffen/mash/mash-harness
mash --version
```

## Uninstall

To remove `/Applications/mash.app` and the `mash` command while leaving your saved conversations and settings in `~/.mash` intact:

```sh
brew uninstall --cask diffen/mash/mash-harness
```

## Direct DMG install

Quit any running `mash`. Download `mash-<version>-macos-arm64.dmg` from the [Releases](https://github.com/diffen/homebrew-mash/releases) page and drag `mash.app` into `/Applications`. Install Python 3.11 or later if necessary. The desktop app uses `python3` from your login shell `PATH`, or `MASH_PYTHON` if set. Run the CLI by its full path or link it into a directory on your `PATH`:

```sh
/Applications/mash.app/Contents/Resources/mash.pyz --version
```

## Bug reports and license

Report bugs at https://github.com/diffen/homebrew-mash/issues.

Licensed under the MIT License. See [LICENSE](LICENSE).
