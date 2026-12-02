class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.46/upstate_0.2.46_darwin_amd64.tar.gz"
      sha256 "e310e5da1c83e65a4707fd578c71bed2581d4113144cff177ced3dbf06c52de1"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.46/upstate_0.2.46_darwin_arm64.tar.gz"
      sha256 "3881db59841f30239f5ddba74945a0b79881dde075f56d7fc4de59db6d7a26dd"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.46/upstate_0.2.46_linux_amd64.tar.gz"
      sha256 "ae0b0432bbf53560af591d221d9ed59a1139f5be07d7c5be135664a50b8c1870"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.46/upstate_0.2.46_linux_arm64.tar.gz"
      sha256 "f9551e9aa2fe95e02db0278c7fdd2fcad788858c509cb37169e473627e9274d4"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
