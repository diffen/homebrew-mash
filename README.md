# mash Homebrew Tap

Public Homebrew tap and macOS beta releases for **mash** (Multi Agent Super Harness), a multi-agent harness that runs an implementer and a reviewer on one task.

- Releases: https://github.com/diffen/homebrew-mash/releases
- Bug reports: https://github.com/diffen/homebrew-mash/issues

## Requirements

- Apple Silicon Mac (`arm64`) with macOS 14.0 or later.
- Python 3.11 or later.
- Put Homebrew's `bin` directory (`/opt/homebrew/bin`) before `/usr/bin` on your login shell `PATH` so `python3` resolves to Homebrew Python 3.11 or later instead of an older system Python.
- The first-party provider command-line tools that you want to use, installed and signed in.

## Install with Homebrew

Always use the full cask name `diffen/mash/mash-harness`. If you ran `brew tap diffen/mash` first, run `brew trust --cask diffen/mash/mash-harness` before you install.

```sh
brew install --cask diffen/mash/mash-harness
mash --version
open -a mash
```

## Upgrade with Homebrew

Quit `mash` (`Command-Q`) before you upgrade so Homebrew does not replace the app during active turns. Then run these commands to get a later beta:

```sh
brew update
brew upgrade --cask diffen/mash/mash-harness
mash --version
```

## Uninstall

To remove the app and the `mash` command while leaving `~/.mash` intact:

```sh
brew uninstall --cask diffen/mash/mash-harness
```

## Direct DMG install

Quit any running `mash`. Download the DMG from the [Releases](https://github.com/diffen/homebrew-mash/releases) page and drag `mash.app` into `/Applications`. Install Python 3.11 or later if necessary. The desktop app uses `python3` from your login shell `PATH`, or `MASH_PYTHON` if set. Run the CLI by its full path or link it into a directory on your `PATH`:

```sh
/Applications/mash.app/Contents/Resources/mash.pyz --version
```

## First launch

On first launch, macOS can block the app because it cannot verify the developer. Confirm that you installed mash with `brew install --cask diffen/mash/mash-harness` or downloaded the DMG from the [Releases](https://github.com/diffen/homebrew-mash/releases) page. Then open **System Settings > Privacy & Security > Open Anyway**. Homebrew also applies quarantine to its downloads.

Both install methods require you to install and sign in to the provider CLIs that you want to use.

## Bug reports

Report bugs at https://github.com/diffen/homebrew-mash/issues.
