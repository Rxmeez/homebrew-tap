class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.39.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "11a9dd621ef6f9cd73a640b2a97f123a2e27d4df99e58caa35403c31f94316a7"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.39.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "fce96f7aba79294fc3277510f1a1e24653c1d4ee5a9dbf371ae7d15b76427eb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.39.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cd91a6e390ad39f26a5268c17c4e8d5dad97be4dd257bffa10beea413e85e14"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.39.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "687f40a3a15108af53fcdd45c012ecd314d7a524c9fca14130ae3e50ba297ff5"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
