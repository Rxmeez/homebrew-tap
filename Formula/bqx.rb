class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  version "0.10.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.10.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "a22fd061defc1c4ba42722ec33327f8182303294552b7ccc86fb2dac70810ff9"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.10.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "9f4e87d9a9a3f9dc56327fc731f97f508222655a43bf7f72cbed697896f96f4a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.10.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1bbe2c622db405859e74d59d9a4002e50a62d50cab7751024be373dacbe2efe"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
