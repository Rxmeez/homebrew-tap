class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.18.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "ed502ef01e2461a804e4dcb9063f49ef8cded9b84b19ff87c7bff8d74c485ffd"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.18.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "ed196c99cd63c5064e9c97c438cfe2e2ae5970a7a5a00e1954965dd6ef33d1bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.18.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dd8671ae1e20dabca0c11d5f23224a2a82f3e7f1cac8210b5e7ea8b8bbe40ec"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.18.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11b783cc1d667fd0d34116eed45768518a11b60a1193026765bdf6e7aff45456"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
