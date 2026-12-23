class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.86/upstate_0.2.86_darwin_amd64.tar.gz"
      sha256 "62702a21bae3d2381dbcc0b7546a5c9aefa6adc9728bde7b9d940579eff2daf9"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.86/upstate_0.2.86_darwin_arm64.tar.gz"
      sha256 "a7b3088ddae274398fcf17033b9c8f86021c61a9e00f9779bce4dbbdca479f2d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.86/upstate_0.2.86_linux_amd64.tar.gz"
      sha256 "6258416488e629395dea7e738e4ae7173735eb538c370937f44cf1c591edccb6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.86/upstate_0.2.86_linux_arm64.tar.gz"
      sha256 "5158d0a53ec74667ff20d90be226bc67dc79a429b9f6e5abde1cf4b60f60bde8"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
