class Hgi < Formula
  desc "Command-line client for the HG Insights MCP server"
  homepage "https://github.com/HGInsights/hgi-cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.4.0/hgi-v0.4.0-darwin-arm64.tar.gz"
      sha256 "7e33315665ab28cac55f53fb873bb7e3951d66d47e525c89558ed11943055d7a"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.4.0/hgi-v0.4.0-darwin-x64.tar.gz"
      sha256 "1154d15495212402c94cb10f94b82e961cb60c5485ba0319ec3a8e97b2653bbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.4.0/hgi-v0.4.0-linux-arm64.tar.gz"
      sha256 "6a997607e3d489466d2a0c827c7449cbc0940191d8f8e46fcc035904b4be2599"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.4.0/hgi-v0.4.0-linux-x64.tar.gz"
      sha256 "66bbede23bc6b1925e522d2cb4fe8e3ea366d5a7356902daac72c377e1d61bd8"
    end
  end

  # The binary is a signed single-executable application. Stripping or relinking it would remove the
  # embedded program and invalidate the macOS signature, so Homebrew must leave it byte-for-byte alone.
  skip_clean "bin/hgi"

  def install
    bin.install "hgi"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES", "NODE_LICENSE"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/hgi --version").strip
  end
end
