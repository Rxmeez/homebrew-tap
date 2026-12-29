class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.15.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "3a63b4d6a675ffd5f876c29a540c72ff390a0fde857265bb6dcec66d71f04870"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.15.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "a9b04aa937bbb6cd7e1ddada773870cb4f68f222e0f03ee303dbd0bf39b808fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.15.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59a923f3d033af6be5f9f0575cc490dac7b043728ce87daefed8b9734f962d6b"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.15.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e79f2344778575804392a744bd151dfb7ae64363979ddd34c1a316fd68533a9"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
