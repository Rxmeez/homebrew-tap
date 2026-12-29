class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.24.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "c3f41691bfa2d11c73245fdb67f1400944d74d338c32e01fe4ff762420b91183"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.24.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "5e6809b7241d745546a366ab4a6314a98ca5c0c35103b44e86289a9444c1876a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.24.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63c7c0bb3aeb619a984ca2e0d5f7a6cc02d39b62d7f99ef823a1a87e941fdfa3"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.24.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "664c9126914466ceb69f12831bd4fc43dcacfbcf2b7504c2171559805788ff64"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
