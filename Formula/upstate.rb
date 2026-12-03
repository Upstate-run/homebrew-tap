class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.51/upstate_0.2.51_darwin_amd64.tar.gz"
      sha256 "59abb9434af9702599e4c240dafd6571f81a27fd78effc1acb1c15c46d8a8b2e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.51/upstate_0.2.51_darwin_arm64.tar.gz"
      sha256 "fe2f561c378c59f61d1c923e462bfca5e057685b622a13976df0c900e043ac6f"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.51/upstate_0.2.51_linux_amd64.tar.gz"
      sha256 "28af99321ffb3546ede8a03acbefd26af341402ed0feea335a08e7efcd8c693b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.51/upstate_0.2.51_linux_arm64.tar.gz"
      sha256 "c2684e0e98ddc278bc09b7a5d8d026d18f9c0712f3eeb206ae26bf8860dc006d"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
