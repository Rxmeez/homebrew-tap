class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.43.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "632317ebc22e3fb3843e95f038ad88ff8d13a097383a26f8a51988c274bb0eff"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.43.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "3d19748a7c7dbe6fca512f58c67e1defce695fe51d47b4ad87d7f782146546fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.43.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2956e77cf6bf344bfdb7a317a1859d24dc73f25e82d1d171b074eb9d94eedba"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.43.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6d78130c84bc42e01e4fbff5c825f7566499f1d91075fedfe09e69410044ac8"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
