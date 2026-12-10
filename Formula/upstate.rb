class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.61/upstate_0.2.61_darwin_amd64.tar.gz"
      sha256 "e46d4bbb98f4d8a338b27b3604c7aff846cf349d2b418a89bc79841742b635bc"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.61/upstate_0.2.61_darwin_arm64.tar.gz"
      sha256 "805ad4d394985d2c14082d8fdfbee7bfc24793ceea9ab17125a9f2fd1941d8ea"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.61/upstate_0.2.61_linux_amd64.tar.gz"
      sha256 "ca67eb3ff5d75e575148bdfcee6d4901509f3869b1a92ff53f54b5e18f8715df"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.61/upstate_0.2.61_linux_arm64.tar.gz"
      sha256 "e78033e50cfa4b3ef1a98bf31152ed6795ae8ca10483e3216fa42f51d6da1b3a"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
