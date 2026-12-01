class Dbjack < Formula
  desc "Self-hosted web database console and SQL GUI for 8 database engines"
  homepage "https://awesomedog.github.io/dbjack/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.1/dbjack-darwin-arm64"
      sha256 "d59233ce44aaa98623a6f206d79af3337e33f88907e4d019d8e3aa2b1c45e381"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.1/dbjack-darwin-amd64"
      sha256 "cb530690a323b2ef9537d190c48b4ba829427e01ba9883987163f5904f0aef1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.1/dbjack-linux-arm64"
      sha256 "2a8fab74bd05184d893fa41c134d4272e5e2f7f0a50f4ee1eb37a0758a879705"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.1/dbjack-linux-amd64"
      sha256 "f3c86ba68ebe54a1227ed9a00cb8f80944254f1c128ca3a9da2134beffc12bc0"
    end
  end

  def install
    # Release assets are single binaries, not archives.
    bin.install Dir.glob("dbjack-*").first => "dbjack"
  end

  test do
    assert_match "dbjack v#{version}", shell_output("#{bin}/dbjack --version")
  end
end
