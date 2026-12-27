class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.108/upstate_0.2.108_darwin_amd64.tar.gz"
      sha256 "5b6f3d583e30620d05c17e522f3be89bc3588205f15a0abb4a1e096d5e2dd102"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.108/upstate_0.2.108_darwin_arm64.tar.gz"
      sha256 "9e664f4d9fff68167110e94e937f550be1bd4c6ea6c56bdc135fc3ea41eefe60"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.108/upstate_0.2.108_linux_amd64.tar.gz"
      sha256 "94c64c30d8978e7d2360fa9e025c0e3a8dc3e52fb60e61433c51f0cfcc611b05"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.108/upstate_0.2.108_linux_arm64.tar.gz"
      sha256 "96ab1772a3818c7fc13eb767214a0b700c35fa4d4b7d16e58df3ec84accf7dd8"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
