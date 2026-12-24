class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.97/upstate_0.2.97_darwin_amd64.tar.gz"
      sha256 "420933bc1818fec7e99ba6ba9a74ccab81dceab146b446b017cca233be6f06fd"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.97/upstate_0.2.97_darwin_arm64.tar.gz"
      sha256 "35dbb852e4487f0a19366a327f03da2f2f06b5417af921333026170f1bc15913"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.97/upstate_0.2.97_linux_amd64.tar.gz"
      sha256 "1f6f24701b1929f1bc909a6bc1157f593fd7ea5f90b913093d60e22ad7c5ce6e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.97/upstate_0.2.97_linux_arm64.tar.gz"
      sha256 "e1631c963b548b1727c2dce087b65fe836a1643d909d7ef3a9b4b4b7385149d8"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
