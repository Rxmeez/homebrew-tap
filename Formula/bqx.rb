class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.27.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "98792e216a6a67fe01001e7b6435c43f1c3f1d822a7d657db6b992b0fddbbdd1"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.27.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "67f00b14e8e420c387677445cee272618889d6588d2bd002f9112194cd5892aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.27.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b047bb6ec2284a1ba0fa2449f6597526f1755f6b49e3d007c117f908df3e6e09"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.27.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3e1e9006c745680d37204fe739a0ef36988f6cc4c94501bb8120292f122634c"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
