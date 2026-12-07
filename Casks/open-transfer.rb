cask "open-transfer" do
  arch arm: "arm64", intel: "x64"

  version "4.1.1"
  sha256 arm:   "4a69f0617ec603fb6dac30347d35a250cbde3deed1c862830218fbb4323eb18f",
         intel: "a45f1390f1611c0b0b0f17aaf933af8189cef1c48940f70f6c9be092061e6636"

  url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-macos-#{arch}.dmg"
  name "Open Transfer"
  desc "Share files between nearby devices over Wi-Fi, like AirDrop"
  homepage "https://itsonu.github.io/open-transfer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Open Transfer.app"

  uninstall quit: "io.github.itsonu.opentransfer"

  # Received files stay in ~/Downloads/Open Transfer.
  zap trash: [
    "~/Library/Caches/io.github.itsonu.opentransfer",
    "~/Library/Preferences/io.github.itsonu.opentransfer.plist",
    "~/Library/Saved Application State/io.github.itsonu.opentransfer.savedState",
    "~/Library/WebKit/io.github.itsonu.opentransfer",
  ]

  caveats <<~EOS
    Open Transfer is not notarized by Apple yet, so macOS blocks the first launch.
    Open it once from System Settings -> Privacy & Security -> "Open Anyway".
    Allow local network access when asked, so nearby devices can find it.
  EOS
end
