cask "vesper" do
  version "1.3.0"
  sha256 "6f53721a837a6ca881190b0858040dd52607b031145ed309cdfc74998ca7c930"

  url "https://github.com/ashenray/Vesper/releases/download/v#{version}/Vesper-v#{version}-macOS-Universal.dmg"
  name "Vesper"
  desc "Native, lightweight display controller with ambient light adaptation, DDC/CI, sync, and HiDPI"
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
