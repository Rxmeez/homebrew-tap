class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.34.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "96539d61530acb0202732f83f8740f2b1e5e5ee151974948ee3626eff03da4a3"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.34.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "35d91a3e7bb14b217d480409ece134fa924d6a6a090991275f1978a6cffa0c3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.34.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd3a394791bffb3c401847bd38ef8a27bb9e716f781e814141d64da790c9d858"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.34.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17fac52290f309a2de0c03c7128d2742503496ce04bce5079021babd531f1f9f"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
