class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.41.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "6547093924f79c50783f77a3a8cb25307e72237d7e0ee88dc8b6cc394e48c1e5"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.41.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "428affb6eb45e496b12a092d74f4f91a4954502c4309e522476270de4977537e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.41.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d325ac50c419d0ddf2daaca96108ec5d103d329d8a3d6f6107e101083473ea47"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.41.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3af2f47921071ef6722638733f21589157a15c8a85d9c32338ce5eb9044c2bf1"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
