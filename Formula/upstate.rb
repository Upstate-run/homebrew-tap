class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.66/upstate_0.2.66_darwin_amd64.tar.gz"
      sha256 "8b72342fded24d672ebc6cc4211441a4c93c366e10cffff3919b6ace07d8f11c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.66/upstate_0.2.66_darwin_arm64.tar.gz"
      sha256 "d4b3ea04c5a00701582381db994ddac84f80589abb6041c01a867d2111b60827"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.66/upstate_0.2.66_linux_amd64.tar.gz"
      sha256 "d233d4855e5da9b20c6fc07fd3d87bf71a169b3b6ac347c321aa7bbde89b01ef"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.66/upstate_0.2.66_linux_arm64.tar.gz"
      sha256 "85172815335bfcf84641e7e62ecee1c92f247c5297653e8528a2ed4354e99164"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
