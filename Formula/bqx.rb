class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.26.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "4d8f28a1ed2cb7484f1465691f874c8e740cb0b2c9caba173a6aca6acfe5a1c8"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.26.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "c82a2cca0ea229ad63ad26e8ad9dfe8bc880cbf6fe1909043fc04dd4c65a4cd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.26.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc21a1165615bc9094b7f04b1b75f0e2ce6b37dca87224cff9ba94f658e3634f"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.26.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f6a9f2480e1ccb431109c45a5a258b18aad7e59405c7cb9bf41e251b868a313"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
