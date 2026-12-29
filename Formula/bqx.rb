class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.25.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "9af8c93af11dd42f0dc7d73fee585d61985e3ee9dbed3f93edbbbde1768ce354"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.25.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "1b710d313ee2bc8dbc7d9479eb1b759a04a1b7d8a246119b42c2c4a2dab35cc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.25.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e92457721817a1de4f6f468877ac5c3d622be26cc81bffa7b15a51386cb6d342"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.25.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad501af438a591f200f8e0d33d36b78535e9b8943e9a051eb4e3d24da254e179"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
