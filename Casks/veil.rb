cask "veil" do
  version "1.0.2"
  sha256 "ff08ac5c2149a5c47a5640cc07c9358c9f4200c9d545c3a50289e31c3820cc9d"

  url "https://github.com/ashenray/Veil/releases/download/v#{version}/Veil-v#{version}-macOS-Universal.dmg"
  name "Veil"
  desc "Zero-permission, whisper-quiet macOS menu bar manager"
  homepage "https://github.com/ashenray/Veil"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Veil.app"

  zap trash: [
    "~/Library/Preferences/com.ashenray.veil.plist",
    "~/Library/LaunchAgents/com.ashenray.veil.plist",
  ]

  caveats <<~EOS
    Veil is an unsigned open-source macOS application.
    To avoid the macOS Gatekeeper warning on first launch, install with:
      brew install --cask --no-quarantine ashenray/tap/veil

    Or remove the quarantine attribute after installation:
      xattr -cr /Applications/Veil.app
  EOS
end
