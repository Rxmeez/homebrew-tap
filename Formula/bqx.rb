class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.23.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "f0b3ad99adbfd90e5e97c5de6170b586575877c0393fcaf8cc346177952ffd8f"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.23.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "8184c2eea73dd8811fbae33c7ba633ff8751d6c7ed1c5cc72fc84bc12f05ab02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.23.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea9479cd2eba9972501d0222c1808211c11be368e912b62f6aa2ff666a82d1f3"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.23.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3eff67dc44909eba38f848eb83857e5e432cfa6b1637145734c6baa45d79727"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
