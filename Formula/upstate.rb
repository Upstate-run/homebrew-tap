class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.105/upstate_0.2.105_darwin_amd64.tar.gz"
      sha256 "99b612f28b9fcea54f10d27bb38455511ea5bf78e1fc1fefec35cf6862bd505e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.105/upstate_0.2.105_darwin_arm64.tar.gz"
      sha256 "7c93b9a67ae8820e4e9a9f67897761734342603bcc52d805c16be87f0582cd00"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.105/upstate_0.2.105_linux_amd64.tar.gz"
      sha256 "3d71a28f514e18822836557ffcd2427a968ab34aac0454404e26519a73c8c3e8"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.105/upstate_0.2.105_linux_arm64.tar.gz"
      sha256 "1a30fe5c532f1204dab48c9c0cee4839986429aef340505f6e76f6818c30fdbd"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
