class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.46.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "23ceeaa7929c8c85ac952031d4e0a88ebd6e5e0f44ad5ce26f63e0e8f032b31e"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.46.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "e8c463bf4b21d134d3751970a9d559f4b5ebc33e173562f03a75b9a99ba5418b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.46.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "836fbb69d05ffb3c81f6274b3dd9adf1911bd3ba311ef8e4405b6bcb02789593"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.46.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddf499badcb51f2385b048d1e521a501c95d0da52d67a510fe5f316ead85987a"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
