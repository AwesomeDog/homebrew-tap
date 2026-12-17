class Rapidocr < Formula
  desc "Standalone OCR command-line tool and HTTP server with bundled ONNX models"
  homepage "https://github.com/AwesomeDog/RapidOCR-CLI"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AwesomeDog/RapidOCR-CLI/releases/download/v3.10.1/rapidocr-macos-arm64.tar.gz"
      sha256 "0edd6278e68734f5230e3244a54bb2a86e94d96dec8067c203c5b30f90376ef7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AwesomeDog/RapidOCR-CLI/releases/download/v3.10.1/rapidocr-linux-arm64.tar.gz"
      sha256 "c2f6d09198b8ee20cf838852652d81ef292f3e86e2107a6650fb60c57e424c26"
    end
    on_intel do
      url "https://github.com/AwesomeDog/RapidOCR-CLI/releases/download/v3.10.1/rapidocr-linux-x86_64.tar.gz"
      sha256 "2a1a3c85b4ca0a99c32d05632481c460fcc843da274c5a222a73ae86611cca5d"
    end
  end

  def install
    # Homebrew stages into the archive's single rapidocr-<os>-<arch>/
    # directory, so the current directory holds rapidocr and _internal.
    # PyInstaller one-folder bundle: the executable needs its _internal/
    # directory (config, ONNX models, web UI) next to it, so keep the whole
    # unpacked tree in libexec and expose only the executable in bin.
    libexec.install Dir["*"]
    # GitHub's artifact upload/download drops the executable bit in releases.
    chmod "+x", libexec/"rapidocr"
    bin.install_symlink libexec/"rapidocr"

    return unless OS.mac?

    # macOS quarantines downloaded binaries, which triggers a Gatekeeper prompt
    # on first run. Clear the flag right after install.
    attributes = Utils.safe_popen_read("/usr/bin/xattr", libexec/"rapidocr").lines(chomp: true)
    system "/usr/bin/xattr", "-dr", "com.apple.quarantine", libexec if attributes.include?("com.apple.quarantine")
  end

  test do
    assert_match "rapidocr #{version}", shell_output("#{bin}/rapidocr --version")
  end
end
