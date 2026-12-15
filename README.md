# Rustyard Homebrew tap

Homebrew cask for [Rustyard](https://github.com/rustyardorg/rustyard), the app store for applications written in Rust.

```sh
brew install --cask rustyardorg/tap/rustyard
```

This installs `Rustyard.app` in `/Applications` and the `rustyard` command. One universal app for Apple silicon and Intel, macOS 11 or later.

```sh
brew upgrade --cask rustyard
brew uninstall --cask rustyard
```

## How the cask stays current

- Rustyard's Release workflow attaches `Rustyard-vX.Y.Z-macos-universal.zip` and its `.sha256` to each GitHub release.
- [`update-cask.yml`](.github/workflows/update-cask.yml) runs every hour (and on request), reads the latest release, checks the zip against its `.sha256`, and commits the new `version` and `sha256`.
- When the rustyard repo has a `HOMEBREW_TAP_TOKEN` secret (a token that can run workflows here), its Release workflow starts that update right after publishing.
- [`test.yml`](.github/workflows/test.yml) audits the cask and installs it on macOS on every push.

The app is ad-hoc signed and not notarized, so the cask clears the quarantine flag after installing.
