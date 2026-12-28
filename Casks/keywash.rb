cask "keywash" do
  arch arm: "arm64"
  version "0.0.1"
  sha256 "f730ee1c43164160290b27a9b82994df1d2778f705d140c63305bb270a866735"

  url "https://github.com/iuhgnauh/keywash/releases/download/v#{version}/KeyWash-#{version}-#{arch}.zip"
  name "KeyWash"
  desc "Minimal non-resident keyboard and screen cleaning lock for macOS"
  homepage "https://github.com/iuhgnauh/keywash"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "KeyWash.app"

  uninstall quit: "io.github.iuhgnauh.keywash"

  caveats <<~EOS
    KeyWash is ad-hoc signed without an Apple Developer ID.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/KeyWash.app
    or allow it in System Settings > Privacy & Security.

    Hold Option while opening KeyWash.app to jump straight to Settings.
  EOS

  zap trash: [
    "~/.config/keywash",
  ]
end
