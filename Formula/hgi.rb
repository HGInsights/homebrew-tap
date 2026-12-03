class Hgi < Formula
  desc "Command-line client for the HG Insights MCP server"
  homepage "https://github.com/HGInsights/hgi-cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.3.0/hgi-v0.3.0-darwin-arm64.tar.gz"
      sha256 "75794f93946e528df68d26c2457fee282c3b7e7975dcd5dc8037a4dc90b53f90"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.3.0/hgi-v0.3.0-darwin-x64.tar.gz"
      sha256 "d33b2030a047d4b44ba5e51d2a97d2fd85bf6b7e89dd14cfb8963060f3a5e8b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.3.0/hgi-v0.3.0-linux-arm64.tar.gz"
      sha256 "cb62dd83968126377d1538f28fb6e6ceee6ae173be45f4c44780279f30ee8039"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.3.0/hgi-v0.3.0-linux-x64.tar.gz"
      sha256 "84bab2d2bd6f572124a7dbe26e540011f4957777b466d4f74ddabac95261100e"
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
