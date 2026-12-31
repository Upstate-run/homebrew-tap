class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.118/upstate_0.2.118_darwin_amd64.tar.gz"
      sha256 "43a81c20413fad50d09d464ca7605f1300fb6ed607712a773eb89cd9d5f0ad8b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.118/upstate_0.2.118_darwin_arm64.tar.gz"
      sha256 "f958028271ac073d8c808ee43ac1f1f69b2babc64c4806e491252234c6c5ff3a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.118/upstate_0.2.118_linux_amd64.tar.gz"
      sha256 "4f29dd6ce9fdf593b5b5f251ffcc65968605c5a2b8336264db6d949c1671ca2c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.118/upstate_0.2.118_linux_arm64.tar.gz"
      sha256 "d29d0e8c1ca302d9374b69db80acd1676893374720bf65d356d47913f50490a4"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
