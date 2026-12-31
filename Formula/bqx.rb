class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.47.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "b686f045c37d73bfd3d6392877fdf3635c30a27c6c43991a34b04eff192b1615"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.47.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "fdcba99ffd21f097c6c52a70b433a15e8e4de4ec3b1b09a3de3d676cbdd02173"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.47.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5a8fd22f4dd7e90df50f95edf251c42235b2c006878470f445c48101f7b8102"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.47.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0e8f63e96bc01875bdeac324add416f40cd5306a1adf7980512d4fa29b31917"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
