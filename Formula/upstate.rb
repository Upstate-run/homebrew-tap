class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.75/upstate_0.2.75_darwin_amd64.tar.gz"
      sha256 "ae919256b1ab4730ec880b20704177fb136662f3e9da6e48be20984c2ce7a2a3"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.75/upstate_0.2.75_darwin_arm64.tar.gz"
      sha256 "8a1cdf40143ffd43f14c38998230cd1d06fce79bded8d0b910a4a644133a8c9c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.75/upstate_0.2.75_linux_amd64.tar.gz"
      sha256 "a749262a1b8c42623dd32cca5fc61736c80be265bbeeb50ffc879d958b2fc3fd"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.75/upstate_0.2.75_linux_arm64.tar.gz"
      sha256 "c8bacdb82d5eed393f7fef8badab0cf3d8ef65d0a10f4bf35bedd136a6aff8be"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
