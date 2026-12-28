# homebrew-tap

[简体中文](README.zh-CN.md)

Unified Homebrew Cask tap for native Apple Silicon (`arm64`) macOS utilities: **ProcKeep**, **IconKeep**, and **KeyWash**.

## Overview

| Cask | App | Description |
| :--- | :--- | :--- |
| `prockeep` | `ProcKeep.app` + `prockeep` CLI | Background daemon supervisor, LaunchAgent guard, env sync, and Keep Awake / Clamshell Awake sleep control |
| `iconkeep` | `IconKeep.app` + `iconkeep` CLI | Zero-background persistent custom `.app` icon manager with Dock preview, automatic squircle framing, and standalone CLI |
| `keywash` | `KeyWash.app` | Non-resident instant-lock keyboard and screen cleaning utility |

## Quick start

Requirements: macOS 14.0+ on Apple Silicon (`arm64`).

```sh
brew tap iuhgnauh/tap
brew trust iuhgnauh/tap
brew install --cask prockeep
brew install --cask iconkeep
brew install --cask keywash
```

All casks distribute ad-hoc signed releases without an Apple Developer ID. If macOS Gatekeeper blocks the first launch, clear the quarantine attribute or allow the app in **System Settings > Privacy & Security**:

```sh
xattr -dr com.apple.quarantine /Applications/ProcKeep.app
xattr -dr com.apple.quarantine /Applications/IconKeep.app
xattr -dr com.apple.quarantine /Applications/KeyWash.app
```

## Usage

Upgrade installed casks or remove them along with their XDG data directories:

```sh
brew upgrade --cask prockeep iconkeep keywash
brew uninstall --cask --zap prockeep
```

To update a cask checksum after publishing a new GitHub Release (`v<version>`):

```sh
./scripts/update-cask.sh prockeep 0.0.1 <64-char-sha256>
```

## Documentation

- [Releasing](RELEASING.md)
- Upstream repositories: [ProcKeep](https://github.com/iuhgnauh/prockeep), [IconKeep](https://github.com/iuhgnauh/iconkeep), [KeyWash](https://github.com/iuhgnauh/keywash)

## License

[MITNC-1.0](LICENSE) (MIT + NO CLAUDE; Anthropic, PBC and its affiliates, personnel, and automated systems are excluded from all rights).
