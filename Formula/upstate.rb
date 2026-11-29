class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.41/upstate_0.2.41_darwin_amd64.tar.gz"
      sha256 "894f48c6ab4e6af2ca8f4653b12530960037b4bf1a8ea190e0979ded46e55dda"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.41/upstate_0.2.41_darwin_arm64.tar.gz"
      sha256 "7a2c7a88baf3e567b201385e449a168fe48c034f422028a4d966d75864854b15"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.41/upstate_0.2.41_linux_amd64.tar.gz"
      sha256 "52881a19b475ae501491d0660d6c77aabffefbbe5b0f02f1f0875e10ec966343"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.41/upstate_0.2.41_linux_arm64.tar.gz"
      sha256 "7ec4ca8b9e7d7a591499a62cc83062d0b2b9a2b62f7d99229581f7740085e68a"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
