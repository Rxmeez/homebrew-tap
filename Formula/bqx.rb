class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.38.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "ab798927ae2d1a977fad687f35fabe5dba508e9a92bda3337da7816201df40b5"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.38.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "bfd5eacda098e07d7f0a79e362ab925991e3859e8cd2e072659a9976e751da08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.38.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b451320ef4491d7905cc83bc5003c202f92c1765b7bb0fd4f6780fde2819103"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.38.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa508d2a257794939a5fb154c0621b4e49160f459fc442d286be332d960a78d5"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
