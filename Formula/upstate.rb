class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.64/upstate_0.2.64_darwin_amd64.tar.gz"
      sha256 "cf174390d0cc910bc7271243d3f44034730050e1f30305e6f6c6d52fa9cb7a7f"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.64/upstate_0.2.64_darwin_arm64.tar.gz"
      sha256 "c3069575646addca1650dc2ce414626778b9d4260bddf1ac1ed1ea1e7f7a9b03"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.64/upstate_0.2.64_linux_amd64.tar.gz"
      sha256 "be642b6c9db80bc192229489f719d3967c6428165d05520475172be347d4923f"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.64/upstate_0.2.64_linux_arm64.tar.gz"
      sha256 "232af117e0dbbd0bc4dbbc47eb9dbcf1be28198bc056735933b2e5b211e58485"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
