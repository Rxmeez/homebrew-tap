class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  no_autobump! because: :requires_manual_review

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.13.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "b9555d7c417820b1d06e94487538b6ad6c83adfc3bc274165b8dc04ea5030da7"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.13.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "8b7420095c78fd8297930190ec5592f33341792e16cb850e00689f08cadaa5be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/archive/refs/tags/v0.13.0.tar.gz"
      sha256 "cd3583428498ccfe224468b9aaee4316fc607179d608de36947bf6f5761f1821"

      depends_on "rust" => :build
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.13.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a345ca9e3b1c36cffa65c26acbfe93a776438c00acbe9ac7d4556b1e21bb217f"
    end
  end

  def install
    if File.exist?("bqx")
      bin.install "bqx"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
