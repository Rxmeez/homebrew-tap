class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.36.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "0264243bb04e866f9d820483abaf83f67ab5b1037df3585a85267f49d699866c"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.36.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "370184b286b24a299df1ed28aa7126eafe973ca01a4fccd4b0622539591ba0ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.36.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36f6335be236e106c5007265371df1cd824cc3578ed2b41be8314d852c5a3f59"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.36.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a73ae52bc55285bd43e7565d29df767ea0e0bf3444eb4c298b47784fc9c57850"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
