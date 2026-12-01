class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.45/upstate_0.2.45_darwin_amd64.tar.gz"
      sha256 "bed117eb51eaff25e87004d5e4513e54c742d0e9f5af05212625f891a894cce6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.45/upstate_0.2.45_darwin_arm64.tar.gz"
      sha256 "9b6bc43294fabb60e4384550f9c1a0856a0099bb46c018e570da287125356af4"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.45/upstate_0.2.45_linux_amd64.tar.gz"
      sha256 "a281c2c799cf72fc8a2db1dc3727976aff23f1e5477062f847e34c19a0b2008b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.45/upstate_0.2.45_linux_arm64.tar.gz"
      sha256 "34265766f54a50be720f511230e5101d7c99ce3b6f146f5300c652c4b05658a2"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
