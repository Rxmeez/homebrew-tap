class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.44.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "aa6e9e1e8cd63473e3c0736e13171d3a01d72d4fd8a81b77918832477b9bdd6f"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.44.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "589e3d264a3604f79b3eff08096df334f10b36e2de8bfd2769c3e0d3c0b89174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.44.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be1be7a8c7674b26f3f1c1c51c3239f41bf127e55c02f58d85c364943edc6e59"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.44.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23a83ffae71385be8447aea7e466a4be86e5ecf52a9593ad26e8467a6eac8402"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
