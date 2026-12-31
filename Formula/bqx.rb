class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.40.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "471c37f260a762111fdec600726550cd7d3b7f1370b1ef0e18650c0d979683d7"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.40.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "6ecdfaad6939212b49fe5a79147f3fe0dd73e1a9e93f9966cecbeeaacdff85dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.40.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "651fdb0247ad0d33af97e406c8d48e2ef9e70debee32fc493a862820171ce48a"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.40.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf725f9a761c8a6cc2685a27bc2bba6d8d41927b40e1ebf7cace49cf62a185a9"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
