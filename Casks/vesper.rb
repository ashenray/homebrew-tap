cask "vesper" do
  version "1.2.0"
  sha256 "028ac418312fbb0392068ee1e61e5ddda3d5080b07ab691dbe90a76a18b09918"

  url "https://github.com/ashenray/Vesper/releases/download/v#{version}/Vesper-v#{version}-macOS-Universal.dmg"
  name "Vesper"
  desc "Native, lightweight display controller with hardware DDC/CI, sync, and HiDPI"
  homepage "https://github.com/ashenray/Vesper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Vesper.app"

  zap trash: [
    "~/Library/Preferences/com.shen.vesper.plist",
    "~/Library/LaunchAgents/com.shen.vesper.plist",
  ]

  caveats <<~EOS
    Vesper is an unsigned open-source macOS application.
    To avoid the macOS Gatekeeper warning on first launch, install with:
      brew install --cask --no-quarantine ashenray/tap/vesper

    Or remove the quarantine attribute after installation:
      xattr -cr /Applications/Vesper.app
  EOS
end
