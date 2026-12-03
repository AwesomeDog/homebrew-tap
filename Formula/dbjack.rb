class Dbjack < Formula
  desc "Self-hosted web database console and SQL GUI for 8 database engines"
  homepage "https://awesomedog.github.io/dbjack/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.4/dbjack-darwin-arm64"
      sha256 "19e16a944cf010ee3effc23c82379915e93a23c6b596d5b9599e1f9fc8de6037"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.4/dbjack-darwin-amd64"
      sha256 "0e79996a49871e5382cf713ba2c048666b7b48728b5ab22e6b24bd6dac0b7403"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.4/dbjack-linux-arm64"
      sha256 "c6fb20e639d1218ca221fa9c874eaf31188eef445d3665a264e1ecf65b5bf97b"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.4/dbjack-linux-amd64"
      sha256 "f973c398a3fe36594dcbb267a548bbd409e146389ecfb37d94940ca6edbde247"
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
