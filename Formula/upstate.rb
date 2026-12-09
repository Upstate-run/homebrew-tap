class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.59/upstate_0.2.59_darwin_amd64.tar.gz"
      sha256 "e8dfde520d50c3e0fd91470eaabd1e36cfccdd7b8745aa2e2a348054cf7bb341"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.59/upstate_0.2.59_darwin_arm64.tar.gz"
      sha256 "6e30d09834016672b02a8292d68de26f3e79b5ef121010214f38566a54d10f24"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.59/upstate_0.2.59_linux_amd64.tar.gz"
      sha256 "bf0d9c9fd6387f60352458c0be79d995193cc08db2fd30e2f13b7edb4dae1210"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.59/upstate_0.2.59_linux_arm64.tar.gz"
      sha256 "8aa8c32abb78d675927ad51d0c217b16428914cf9c985f39ad7677ed4bb98a55"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
