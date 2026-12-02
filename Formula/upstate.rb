class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.48/upstate_0.2.48_darwin_amd64.tar.gz"
      sha256 "0bdd4fe0b739cb1179558a1906f2fd848a4e2ae1043f6cb23c33edb26e239268"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.48/upstate_0.2.48_darwin_arm64.tar.gz"
      sha256 "88cd0610fb71e5aa4617ae86812d9c2ce2776f75411e0d06e2a415d33fa322ba"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.48/upstate_0.2.48_linux_amd64.tar.gz"
      sha256 "e0b3c859bbc0329db891dd73cf70d4712600648fe7d1e9464fd7718c3080b7f3"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.48/upstate_0.2.48_linux_arm64.tar.gz"
      sha256 "2d3f5c43ece40d124236541d90cfed1609dc252d3e7aa60b232a9c638a653c72"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
