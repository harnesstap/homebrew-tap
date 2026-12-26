cask "harnesstap-desktop" do
  arch arm: "aarch64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "0b0fdb1954cfaa9100b85f16bf70a4829805cb17b632aad0f6cee4eb9df77ce9",
         intel: "84651d09abcbfbe6e12f9beaf40ef3895320bfc223466b20b20f1825c0c4363e"

  url "https://github.com/harnesstap/harnesstap/releases/download/v#{version}/HarnessTap_#{version}_#{arch}.dmg"
  name "HarnessTap"
  desc "Desktop app for the HarnessTap agent harness configuration toolkit"
  homepage "https://harnesstap.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "HarnessTap.app"

  zap trash: [
    "~/Library/Application Support/dev.harnesstap.desktop",
    "~/Library/Caches/dev.harnesstap.desktop",
    "~/Library/Preferences/dev.harnesstap.desktop.plist",
    "~/Library/Saved Application State/dev.harnesstap.desktop.savedState",
    "~/Library/WebKit/dev.harnesstap.desktop",
  ]

  caveats <<~EOS
    HarnessTap Desktop is not notarized by Apple yet. The first launch is blocked by
    Gatekeeper: open System Settings > Privacy & Security and click "Open Anyway".

    Your library in ~/.harnesstap is shared with the CLI and is kept by "brew uninstall --zap".
  EOS
end
