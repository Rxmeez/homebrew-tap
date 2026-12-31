class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.42.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "98f5bd96c264ec71593b550841e6df09f4d99486eb1494cb1c89e1ffccd97ce9"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.42.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "ca88e5f44476def1ae8613bc38b13ea388ba5efe8b27f2f770f24b707a79fd59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.42.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7c560bfd13cf8a770071e462398fc862c2cbe4691691e7adea81cb38252bc9e"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.42.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "360f87cde685f5846263167afa88c605a0e371852bd39b9e324fc03d2bdb521d"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
