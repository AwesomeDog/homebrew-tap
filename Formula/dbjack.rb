class Dbjack < Formula
  desc "Self-hosted web database console and SQL GUI for 8 database engines"
  homepage "https://awesomedog.github.io/dbjack/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.7/dbjack-darwin-arm64"
      sha256 "9b6c90c2ff676125bec6a6bcb3b52199b0b9006b1a176fc095a34a41adf14c75"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.7/dbjack-darwin-amd64"
      sha256 "3fad0cd08f7a513f18464a654791caf2397667ba56585bc4f6dea65ff5449e83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.7/dbjack-linux-arm64"
      sha256 "3828312beea521c024a41a38107114f8f36ddbcc12c96c30938568ce0ba3ce62"
    end
    on_intel do
      url "https://github.com/AwesomeDog/dbjack/releases/download/v0.1.7/dbjack-linux-amd64"
      sha256 "0e52b06f92f4be75dc42c4fe7bd13f4c7d1caa4ee6ac5ae7fab660a1333f22ac"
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
