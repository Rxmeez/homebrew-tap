class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.20.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "bcb6d20dad065b4ff3856826b80cf29f87ddebaeefb19748f728439f292ab1ce"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.20.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "8a4fb18fb4293592e6f03aa9a32f64a2744fc8e81a292225f9d058dd3dcc5721"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.20.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "560ee12a1f3532baa5d1bec90538b2739381687a93f5e7467ed782eb356f1861"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.20.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c0ca835046ec56aa54b2b6f5c920bd936405bd5b4a50d5b081d3d85b394a04f"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
