class InfrssServer < Formula
  desc "Server for Infinite RSS Reader"
  homepage "https://awesomedog.github.io/infinite-rss-reader/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/infinite-rss-reader/releases/download/v2.2.1/infrss-server-macos-arm64"
      sha256 "73035ab93b98c3f3080e54a8a99d8831ea85a5622a8f1767331bc15a35fe9f8c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AwesomeDog/infinite-rss-reader/releases/download/v2.2.1/infrss-server-linux-amd64"
      sha256 "e6b7151e7c416809e7322f69d3cd02018324fc24e4d6a858e4f9f9a5be6335f7"
    end
  end

  def install
    bin.install Dir.glob("infrss-server-*").first => "infrss-server"
  end

  test do
    assert_match "infrss-server v#{version}", shell_output("#{bin}/infrss-server --version")
  end
end
