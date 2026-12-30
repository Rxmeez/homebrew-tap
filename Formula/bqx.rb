class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.32.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "6c6b4c529333a0b9619f0f7de667441e86eb206d46aee635da28bdb0a6488602"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.32.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "a3778ea59043540032296b95f650c8c75f85e92f7b88e1cb3d741149c0ffb624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.32.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18bf0c99e87a889bad7f03c860bd30182a02c0fbc86e3d704e15f9944dc08876"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.32.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2139f2766f88cbd1041b275ea2131bcc761ee554a82db965237b453cfe74ec44"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
