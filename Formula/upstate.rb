class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.43/upstate_0.2.43_darwin_amd64.tar.gz"
      sha256 "af34e23d0862a4d0ec6ac0ae0b2590bcdeb3c0885df038738cf793efa004c498"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.43/upstate_0.2.43_darwin_arm64.tar.gz"
      sha256 "4d0d7ee6baa2b84a7dfd1a28a34efdea2a18892a664ec0259fcd07aa56d7de69"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.43/upstate_0.2.43_linux_amd64.tar.gz"
      sha256 "4915a6c7623b3569de3d86fd461ca74f729965f33685d46607434f64d725f8b9"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.43/upstate_0.2.43_linux_arm64.tar.gz"
      sha256 "8b3b13fc5e17eed26adf9d2cbdb0cc103404f3700d96f49ba7362404159281ba"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
