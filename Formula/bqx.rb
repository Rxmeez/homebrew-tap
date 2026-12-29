class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.19.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "df9765e3b44b50d9e8f9db1b9aa998aa5bd5da3aadbeef07167d0c055c4f09cb"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.19.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "7f553bb8269ec3ad71205e8180defc96cf1eab885b102b699226e34f593b360c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.19.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef03bcb7f927d18e07913d339eab235dbefdcc206f829ec09b91dfc2ff69bdf6"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.19.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38628e4d602f074a726bc455e21a3d4b2ffc6ce6574fbe1f1d23a3fd19bf6cd3"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
