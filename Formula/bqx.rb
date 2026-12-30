class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.35.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "e903f479cd3241b93be0d446e47ab13dea475b9f45fdae291ff5cfdf00da2d07"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.35.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "beaa31b90ae2c46401df9df842ad600aaf36cd72a5792ad58143b8f3298bbae1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.35.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88be57392f6c30b5da276811bc5ae1b28c2caa8e66602fe514dcc84a83ea9371"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.35.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a14e60f97ae75fa1cc65ec5c0d84a7ad2f85e3843a7a8acc8bc979e277893f8b"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
