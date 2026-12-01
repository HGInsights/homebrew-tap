class Hgi < Formula
  desc "Command-line client for the HG Insights MCP server"
  homepage "https://github.com/HGInsights/hgi-cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.2.0/hgi-v0.2.0-darwin-arm64.tar.gz"
      sha256 "5ba36555269b403be0d59eb4be065f06c9cce719b6eb4f1fcb08414134537389"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.2.0/hgi-v0.2.0-darwin-x64.tar.gz"
      sha256 "34fe14878c90bc7677c681b6646b4621635f5cef8ad163a844714934075476ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.2.0/hgi-v0.2.0-linux-arm64.tar.gz"
      sha256 "fc1266ba80f17b5efa562c34dfc13cd753ed09d90c3850e777e30ac6964747f3"
    end
    on_intel do
      url "https://github.com/HGInsights/hgi-cli/releases/download/v0.2.0/hgi-v0.2.0-linux-x64.tar.gz"
      sha256 "bc397d9d66721bcd657a374b0a6e987e6a9aa77ad5c98ccc9a89afa034ed924f"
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
