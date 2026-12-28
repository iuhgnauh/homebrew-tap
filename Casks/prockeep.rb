cask "prockeep" do
  arch arm: "arm64"
  version "0.0.1"
  sha256 "009fa9c45200d1cb8b4a2d817849746f1929c8c4ed417f4c8a4e8270401e4619"

  url "https://github.com/iuhgnauh/prockeep/releases/download/v#{version}/ProcKeep-#{version}-#{arch}.zip"
  name "ProcKeep"
  desc "Lightweight macOS background service, LaunchAgent guard, and sleep control manager"
  homepage "https://github.com/iuhgnauh/prockeep"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ProcKeep.app"

  uninstall quit: "io.github.iuhgnauh.prockeep"

  caveats <<~EOS
    ProcKeep is ad-hoc signed without an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/ProcKeep.app
    or allow it in System Settings > Privacy & Security.

    Launch ProcKeep.app once to copy the companion `prockeep` CLI into
    ~/.local/bin/prockeep without creating symbolic links.
  EOS

  zap trash: [
    "~/.config/prockeep",
    "~/.local/share/prockeep",
    "~/.local/state/prockeep",
    "~/.cache/prockeep",
    "~/.local/bin/prockeep",
  ]
end
