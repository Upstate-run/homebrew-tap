class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.121/upstate_0.2.121_darwin_amd64.tar.gz"
      sha256 "dd50c71679db385762e3e37ba5355e1312d6e7692f76fed6a8d3123fc9b06679"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.121/upstate_0.2.121_darwin_arm64.tar.gz"
      sha256 "6eace15de0eceb0454236c5aabd3034e7c66fe88363856de856818597025454f"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.121/upstate_0.2.121_linux_amd64.tar.gz"
      sha256 "5c749f3e601e0309453a958c9876187823516cfb5d1766f1e6af2371657d4935"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.121/upstate_0.2.121_linux_arm64.tar.gz"
      sha256 "857c9f4ab2b1307c6e6ee3beef5d63cc0a53bf94e5fb3112bd11aabfca96c04a"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
