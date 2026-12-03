class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.53/upstate_0.2.53_darwin_amd64.tar.gz"
      sha256 "8a5ff420119730d2121b309438f9424e4feba71a2035ba5745b21e11b7afdbb4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.53/upstate_0.2.53_darwin_arm64.tar.gz"
      sha256 "423f85c33e72116bc58234b4e549047220e95ebb2074d21a3da1f0fa9569b0a2"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.53/upstate_0.2.53_linux_amd64.tar.gz"
      sha256 "09672de88d10cfa47450958734d6d8336ddae3d8f73786416d06c71e07599eea"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.53/upstate_0.2.53_linux_arm64.tar.gz"
      sha256 "28871d04bb76ae4a5f299b51b6d635ba45636c5206bcae89fc23f427782e67fa"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
