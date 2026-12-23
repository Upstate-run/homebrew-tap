class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.89/upstate_0.2.89_darwin_amd64.tar.gz"
      sha256 "36369d6b92049c4db913792ad71197eb7b4b5017b2bdd74602688be29eaa6a47"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.89/upstate_0.2.89_darwin_arm64.tar.gz"
      sha256 "8c847361cab4a85dd8e23cfeb2a872fc55268964050881ed0e4d6c5f101cc345"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.89/upstate_0.2.89_linux_amd64.tar.gz"
      sha256 "ddc95b85443118a976aaafe1eb5b56f50e609be29b4ed56cb754bb9136b34118"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.89/upstate_0.2.89_linux_arm64.tar.gz"
      sha256 "3203ea55c64708bb8d2ed1ec2f9e1181876cc28993e737e39d92ead50b064e03"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
