class Termdroid < Formula
  desc "Terminal cockpit for Android: mirroring, storage, telemetry, and input bridge"
  homepage "https://github.com/SamSeenX/TermDroid"
  version "0.8.4"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/SamSeenX/TermDroid/releases/download/v0.8.4/termdroid-v0.8.4-darwin-arm64.tar.gz"
    sha256 "5c46a111af9f543038d9d130e2f273daff03f39acb0bd97854f0bef5dd470838"
  else
    url "https://github.com/SamSeenX/TermDroid/releases/download/v0.8.4/termdroid-v0.8.4-darwin-amd64.tar.gz"
    sha256 "09a36a31cb92e4cf929e3f68159987415f0919aa069dd8e61059cb13554dde81"
  end

  depends_on "scrcpy"

  def install
    if Hardware::CPU.arm?
      bin.install "termdroid-darwin-arm64" => "termdroid"
    else
      bin.install "termdroid-darwin-amd64" => "termdroid"
    end
  end

  def caveats
    <<~EOS
      ----------------------------------------------------------------------
      Android Control Cockpit Installed Successfully!
      ----------------------------------------------------------------------

      At runtime, adb must be accessible from your PATH.
      If adb is not installed, you can install it via Homebrew Cask:

        brew install --cask android-platform-tools

      To run TermDroid, connect your Android device and run:

        termdroid

      For CLI shortcuts:

        termdroid mirror
        termdroid scan
        termdroid wifi

      ----------------------------------------------------------------------
    EOS
  end

  test do
    system "#{bin}/termdroid", "--help"
  end
end
