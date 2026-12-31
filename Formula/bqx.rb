class Bqx < Formula
  desc "Fast, cost-guarded BigQuery TUI and agent-first CLI"
  homepage "https://github.com/Rxmeez/bqx"
  license "MIT"

  livecheck do
    skip "Multi-platform binary formula updated on release"
  end

  on_macos do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.50.0/bqx-aarch64-apple-darwin.tar.gz"
      sha256 "edc8fe8af60b4feb7b662dddc1f522e17e856da3068c0b866842333edbb69d9d"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.50.0/bqx-x86_64-apple-darwin.tar.gz"
      sha256 "7dd6048cb3e3214dcf5eae7cf133e81f4eaec2f55e4280d76dc453d673903750"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.50.0/bqx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6231addf7b8483884256e7f9d2674e644e37d71bfba0eccd79eefdb665f75fc4"
    end
    on_intel do
      url "https://github.com/Rxmeez/bqx/releases/download/v0.50.0/bqx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5bce8dc2002907127056ea1cbf96c2388879168d5ffc05f33275daed34dba9f"
    end
  end

  def install
    bin.install "bqx"
  end

  test do
    assert_match "bqx", shell_output("#{bin}/bqx --version")
  end
end
