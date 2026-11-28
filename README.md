# petterblaasmo/tap

Homebrew casks for [Lun](https://lunbrowser.com), a small, fast, quiet browser for the Mac.

```sh
brew install --cask petterblaasmo/tap/lun
```

Lun keeps itself up to date once installed. To remove it, and with `--zap` everything it keeps on your Mac (passwords stay in the keychain):

```sh
brew uninstall --cask lun
brew uninstall --zap --cask lun
```

## Keeping the cask current

`.github/workflows/bump.yml` checks Lun's newest release every hour, and when it is newer than the cask, sets `version` and `sha256` from the release's `Lun.dmg` and commits. It can also be run by hand from the Actions tab.
