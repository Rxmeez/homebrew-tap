class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.21.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "5b97c3c7ae315d2c659bf27620fc9b560252fe8111c4b57b669bfb66b95fb707"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.21.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "cb1fa1ee0da14ffbcbe4dc0b04bdc2549757aca2c5caeb187d72539bd91717c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.21.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1caf67c5af0f577fa005bf4db6e408440d39aa3ec6cc15929b8be8b346b8430b"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.21.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d8363d8eecf484c1d818a664fcdde2d3a93f6a4adf5b473161f66d1f912b342"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
