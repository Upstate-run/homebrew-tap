class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.72/upstate_0.2.72_darwin_amd64.tar.gz"
      sha256 "dacd2a8d0893af47bf011e3c3388153c9c73d1f9deeb8cc498849dbd814f29f3"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.72/upstate_0.2.72_darwin_arm64.tar.gz"
      sha256 "7097cdfe634293f5fcbc93aa11ab778102086856813cf6f851ec7541920eced1"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.72/upstate_0.2.72_linux_amd64.tar.gz"
      sha256 "9b129fa1b3bcb80ecdd998f9e8a81d6bb6ecb765b578a9d42bf43e86465410b0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.72/upstate_0.2.72_linux_arm64.tar.gz"
      sha256 "cbd5bdd8c34006033bbc943db986b6b87a3c353ccec207b8942605bb580a5bee"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
