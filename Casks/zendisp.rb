cask "zendisp" do
  version "0.8.0"
  sha256 "a3b0397f4a207909ddbfa1129615197278f1a1b6eb67b6401d86fab84bdbff32"

  url "https://github.com/SamSeenX/ZenDisp/releases/download/v#{version}/ZenDisp.dmg"
  name "ZenDisp"
  desc "Native macOS virtual display manager with zero-copy ScreenCaptureKit streaming"
  homepage "https://zendisp.samseen.dev"

  depends_on macos: :ventura

  app "ZenDisp.app"

  zap trash: [
    "~/Library/Preferences/com.samseen.ZenDisp.plist",
    "~/Library/Saved Application State/com.samseen.ZenDisp.savedState",
  ]
end
