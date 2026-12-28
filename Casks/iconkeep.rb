cask "iconkeep" do
  arch arm: "arm64"
  version "0.0.1"
  sha256 "4086b1a7c8c00bfb731b8e7826b91c4eede5d4275ad4f21602657129412cd0fe"

  url "https://github.com/iuhgnauh/iconkeep/releases/download/v#{version}/IconKeep-#{version}-#{arch}.zip"
  name "IconKeep"
  desc "Zero-background persistent custom application icon manager for macOS"
  homepage "https://github.com/iuhgnauh/iconkeep"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "IconKeep.app"

  uninstall quit: "io.github.iuhgnauh.iconkeep"

  caveats <<~EOS
    IconKeep is ad-hoc signed without an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/IconKeep.app
    or allow it in System Settings > Privacy & Security.

    IconKeep installs no background processes or LaunchAgents. Launch
    IconKeep.app once to copy the standalone `iconkeep` CLI into
    ~/.local/bin/iconkeep without creating symbolic links.
  EOS

  zap trash: [
    "~/.config/iconkeep",
    "~/.local/share/iconkeep",
    "~/.local/state/iconkeep",
    "~/.cache/iconkeep",
    "~/.local/bin/iconkeep",
  ]
end
