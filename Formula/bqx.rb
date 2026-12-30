class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.33.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "3781dc113b2fc3fcae5a43d07a47c6e8a8360980a45d66703c401b2014efe461"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.33.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "5b3f1e7ce764ccf6948bb69d1c55cfee0bb32a0350fb0aec4592828aee82d51f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.33.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b256912c8a9af00c4de5476579598862574b62df72057fc17592bd3c03fb9f73"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.33.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35ac5b2cac713f91fb9007f51e2f185c67577bcc53165c6128e2aace0d40a986"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
