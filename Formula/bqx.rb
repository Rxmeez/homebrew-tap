class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.49.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "4bd16a70c77efb3b1419b15e0c56a089286c9e810ff25308e235e4753948579d"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.49.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "92d005bfbf24332164a283b558e5966704f682d6d00337fa6f7f9f6b4a4b32a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.49.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2fe0b0009ca37eac383e98d117ab0fb812cc7d36aefd154a835b6815a81d0313"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.49.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f9f81ba810a3fa3ce247bd009ae1644b5533381cb673d048add3db5b102b6f5"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
