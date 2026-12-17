cask "zendisp" do
  version "0.8.1"
  sha256 "378c4a2f063c89e7fa316ccfa54abd2f175cb53bdec63d4ca4dcdb122996420b"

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
