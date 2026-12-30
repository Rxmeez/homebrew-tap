class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.37.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "d6d6e8f910f08a814b50766bad9437fb15e1032f42cdc14db663dd38d9caf0f1"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.37.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "21a56fc77e13415b2194db34ade258b3b66d524a7919d43ca586d4236d19aa05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.37.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0a317f9913cebb84e994cb8d82cff493ea5784c834aa89490ffed0023d3c44e"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.37.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ea4acf3df51eb2dd968c462861014444bb98e6ebd08cbdde053542001fd5980"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
