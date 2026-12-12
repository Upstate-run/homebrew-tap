class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.65/upstate_0.2.65_darwin_amd64.tar.gz"
      sha256 "466c54c003a2558c6ac2f1e0a4c041cc5de856c668838c02e6e4501f0883b837"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.65/upstate_0.2.65_darwin_arm64.tar.gz"
      sha256 "0ea23d08937931af1fb6d9cd12e29d124c927f4c5af30333c679c072577d1c78"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.65/upstate_0.2.65_linux_amd64.tar.gz"
      sha256 "9d3e9b2bf68473e2f1327502ad56074f38dbac6c15a083c3da92a90881b9bedf"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.65/upstate_0.2.65_linux_arm64.tar.gz"
      sha256 "5e71f3c4a215c0af815457f82bdde415719b4172e6ac34e770638b73926bba24"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
