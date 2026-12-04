class Termdroid < Formula
  desc "Terminal cockpit for Android: mirroring, storage, telemetry, and input bridge"
  homepage "https://github.com/SamSeenX/TermDroid"
  version "0.8.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/SamSeenX/TermDroid/releases/download/v0.8.3/termdroid-v0.8.3-darwin-arm64.tar.gz"
    sha256 "0bbb455f5ebc97e81061b98a6701c80998650c7d3a0f9cafd830b59ea195c425"
  else
    url "https://github.com/SamSeenX/TermDroid/releases/download/v0.8.3/termdroid-v0.8.3-darwin-amd64.tar.gz"
    sha256 "4a5bb5c4e15d7abab1fcdbbf8e596acfc5cb9937651f9598961a7576a57cd5d2"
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
