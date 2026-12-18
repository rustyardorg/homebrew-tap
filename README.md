# Rustyard Homebrew tap

Homebrew cask and formula for [Rustyard](https://github.com/rustyardorg/rustyard), the app store for applications written in Rust.

```sh
brew install --cask rustyardorg/tap/rustyard
```

This installs `Rustyard.app` in `/Applications` and the `rustyard` command. One universal app for Apple silicon and Intel, macOS 11 or later.

```sh
brew upgrade --cask rustyard
brew uninstall --cask rustyard
```

## Command line only

```sh
brew install rustyardorg/tap/rustyard-cli
```

The `rustyard` command without the window, for macOS and Linux on Apple silicon, Intel, x86-64 and ARM64. The cask already includes the same command, so install one or the other: both put `rustyard` in Homebrew's `bin`.

```sh
brew upgrade rustyardorg/tap/rustyard-cli
brew uninstall rustyardorg/tap/rustyard-cli
```

## How the cask and formula stay current

- Rustyard's Release workflow attaches `Rustyard-vX.Y.Z-macos-universal.zip`, `rustyard-cli-vX.Y.Z-<target>.tar.gz` for four targets, and a `.sha256` for each to every GitHub release.
- Right after publishing, the Release workflow starts [`update-cask.yml`](.github/workflows/update-cask.yml) here, using the `HOMEBREW_TAP_TOKEN` secret in the rustyard repo (a fine-grained token with Actions: read and write on this repo only). The workflow also runs every 6 hours as a fallback.
- A Linux job compares the cask with the latest release. Only when it is behind does a macOS job check the zip against its `.sha256`, set the new `version` and `sha256`, and run the [cask test](.github/actions/test-cask/action.yml): `brew audit --strict`, install, `rustyard --version`, uninstall. The formula is written by [`scripts/update-formula.sh`](scripts/update-formula.sh), which checks all four tarballs against their `.sha256`, and tested on Linux and macOS: `brew audit --strict`, install, `brew test`, uninstall. The commit is pushed only if every test passes. The formula first appears with the first release that has the command-line edition.
- [`test.yml`](.github/workflows/test.yml) runs the same tests on pushes and pull requests, and can be started by hand.

Since 0.8.1 the app is signed with Skretteberg AS's Developer ID and notarized by Apple, so Gatekeeper opens it without help from the cask.
