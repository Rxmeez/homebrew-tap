class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.48.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "673598c34c8316c489ac98ebbb365d97f4e96ad8624ffe4dccec4696e07ae99a"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.48.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "0c30d891b93d096d16c9dc61902a76461b46faf782e1cf990fd7640c96cf5bb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.48.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "458e66858b67093d84e312f0bb4acaceb0bd86be475e9cffbb093ecc282bbd66"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.48.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ecbe0a573a0fd2602111ccde86e0efd6b40dbf06e2eb0564377a861ae757b91"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
