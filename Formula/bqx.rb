class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.28.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "8655d8b92510fcb1ed80b634d3377b909ad2551460522e3c14023bc5bc5b78df"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.28.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "25aba7422a8021b381a12eee76c83e0daccd689c2a1febcd21b557f253bafb2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.28.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c98acc4421a437608cb0850eec37c2b3e25a920868d226a3a3e9d8d8b72a0a87"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.28.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cbbdeca3c157cc80d033452e2b76f2bfdd45b911917c94df22a6d7bc1840b04"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
