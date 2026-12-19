class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.80/upstate_0.2.80_darwin_amd64.tar.gz"
      sha256 "b5e667239df9a2212b9fe127bd9d68f962ced177cbe067e10a09ced649057835"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.80/upstate_0.2.80_darwin_arm64.tar.gz"
      sha256 "f3096777516320974c9fd3019c36b827f9ca023d59ec1df61e8b6eab29632605"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.80/upstate_0.2.80_linux_amd64.tar.gz"
      sha256 "de2593ffa672e1811f50e16b5afef67f2e91c9918c58d1890c4ca105c53c4204"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.80/upstate_0.2.80_linux_arm64.tar.gz"
      sha256 "4c28a58c438ed55521fea5b283823bedfbc075b7a1f476fdc91c8bdfa291e42c"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
