class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.16.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "ee470f4cb48bbd6cd8ce123cd5fd1ec74963f3a1f9c0f62cbd9c2e3385c7c8de"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.16.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "c0c6367c5d9a556a804a66cb94e011c6c362bddd07764e642ac7e18d97b5dc89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.16.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "594e2e3ba2cd89f9b206207b6f3dff534e69d2e7f0d585d8df6dfdaa17b863b6"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.16.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13c8284a4304eea462bfc8f4584796eb1241b7669d3745c38c8fd45eb635f838"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
