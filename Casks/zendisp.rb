cask "zendisp" do
  version "0.7.0"
  sha256 "e1db490fe51667d6dc8e2a104f64a0fe97584dcd3de7cf0ea344b62e1bf5b473"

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
