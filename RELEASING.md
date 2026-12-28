# Releasing homebrew-tap

## Prerequisites

- Confirm the upstream GitHub Release (`v<version>`) is published and contains `<App>-<version>-arm64.zip` and `<App>-<version>-arm64.zip.sha256`.
- Retrieve the 64-character lowercase SHA256 digest from the published `.sha256` asset.

## Release process

1. Update the target cask version and checksum:

```sh
./scripts/update-cask.sh <prockeep|iconkeep|keywash> <version> <64-char-sha256>
```

2. Validate Ruby syntax for all cask definitions:

```sh
ruby -c Casks/*.rb
```

3. Commit the cask update on `main` and push `main` to GitHub.

## Post-release verification

- Run `brew trust iuhgnauh/tap` (first time on newer Homebrew) and `brew update && brew info --cask iuhgnauh/tap/<cask>` to verify Homebrew resolves the new version and download URL.
- Run `brew reinstall --cask iuhgnauh/tap/<cask>` and verify the downloaded archive checksum matches the published GitHub Release asset.
