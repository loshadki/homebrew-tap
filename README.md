# Loshadki's Homebrew tap

Casks for the Mac apps from [loshadki.app](https://loshadki.app/). Each installs the same notarized
download the app's page offers.

```sh
brew install --cask loshadki/tap/<cask>
```

| App | Cask | macOS |
| --- | --- | --- |
| [OpenIn](https://loshadki.app/openin4/) | `openin` | 15.1 or later |
| [OpenIn Helper](https://loshadki.app/openin-helper4/) | `openin-helper` | 15.1 or later |
| [ShellHistory](https://loshadki.app/shellhistory/) | `shellhistory` | 14.5 or later |
| [RenameNinja](https://loshadki.app/renameninja/) | `renameninja` | 14.1 or later |
| [SmartInbox](https://loshadki.app/smartinbox/) | `smartinbox` | 26 or later |
| [ProfileLauncher](https://loshadki.app/profilelauncher/) | `profilelauncher` | 26 or later |
| [Paddock](https://loshadki.app/paddock/) | `paddock` | 26 or later, Apple silicon |
| [JumpView](https://loshadki.app/jumpview/) | `jumpview` | 15.1 or later |
| [JumpImport](https://loshadki.app/jumpimport/) | `jumpimport` | 14.1 or later |

The paid apps start as a trial, and a license from the [store](https://loshadki.app/store/) unlocks
the same app; there's nothing else to download.

## OpenIn is in Homebrew's own casks too

OpenIn is also in [homebrew/cask](https://formulae.brew.sh/cask/openin), which Homebrew's
contributors maintain and their bot updates a few hours after each release:

```sh
brew install --cask openin
```

It's the same app from the same download. The short name `openin` always means Homebrew's cask;
this tap's is `loshadki/tap/openin`, which follows a release the minute it's out. Install one of
the two, not both.

## Trusting the tap

Homebrew 6 and later run a tap's casks only once they're trusted. Installing by the full name, as
above, trusts that one cask. To install by short name instead:

```sh
brew tap loshadki/tap
brew trust --cask loshadki/tap/shellhistory
brew install --cask shellhistory
```

## Updates

The apps update themselves, so their casks say `auto_updates true` and `brew upgrade` leaves them
alone unless you pass `--greedy`. Each cask follows the app's releases: when a release goes out to
everyone, the `loshadki-releases` GitHub App commits its version, checksum, minimum macOS and
architecture here. Beta releases don't change the casks. Everything else in a cask (the
description, what `zap` removes) is edited by hand.

Every change is checked on macOS by `brew test-bot`: style, audit (including Gatekeeper), install
and uninstall. Once a day a check fails if any cask is behind its app's appcast.

## Problems

For a problem with an app, write to support@loshadki.app. For a problem with a cask, open an issue
here.
