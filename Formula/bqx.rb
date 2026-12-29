class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.17.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "cd52e598e65b2ecc3edbb9b4f0158f93f60a6ed6762d301e61087fbbf7629321"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.17.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "18bdfd104316e858ffa828578143a9e3ff1baf15b1c72f6d2a92a45922431218"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.17.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "489c8e32983026da9a10a6ce818ea0054c7496c8a2fc4356f109c106a3ed97cb"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.17.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cfd97d132762ef21c75f31218a33c4471a5881d9288575b0bb691d56c1e2e2e"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
