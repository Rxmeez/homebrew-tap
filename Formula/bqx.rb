class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.22.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "9637b5e03adbcf69fde53349286d6bd17280ad1cc48bff9747e673138f575b42"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.22.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "dbe552d7c273d2512d2da50cb4c5b3ddd5ba7647b37f68a8ad7c7f61008fdb8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.22.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06d678da35172eeba5431baef847b1cb5fd2f59b5ca7e497c384870c3f94e8dc"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.22.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db6e81a03ff252f102fd789c8d3265f0d17a5803ac96389a0e656f7c780988be"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
