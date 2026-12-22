class Dbjack < Formula
  desc "Self-hosted web database console and SQL GUI for 8 database engines"
  homepage "https://awesomedog.github.io/dbjack/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.6/dbjack-darwin-arm64"
      sha256 "51337a95cc644817e05c80eb2896bd11547f0ee3141989d81bc307b948e5c46a"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.6/dbjack-darwin-amd64"
      sha256 "c1d467ac3922f60ea9277c12ba7f9868667b18eae1058abc62db69e0c393eebc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.6/dbjack-linux-arm64"
      sha256 "ef7e6d6c3d8ab1bc3f62ed935483c45b9696adc0900f55fe5b0c2d99e1360717"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.6/dbjack-linux-amd64"
      sha256 "ab25435ab0ed48ba77822ff77d6499d4dc63166952f5cd8fb4d5f4d4b844b596"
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
