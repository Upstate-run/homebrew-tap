class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.58/upstate_0.2.58_darwin_amd64.tar.gz"
      sha256 "4160259e48e1fb5f6246b383098b6f55e871d9d8c5cdbd14910fe1120d3d1647"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.58/upstate_0.2.58_darwin_arm64.tar.gz"
      sha256 "b2221c38d66c372e58fbf08a50260b0f320b4666317683ae1aca8628ed81e57d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.58/upstate_0.2.58_linux_amd64.tar.gz"
      sha256 "4bd63c8523dd0096386184a330f60e53a05919cfefe517a663108a4c5b7efded"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.58/upstate_0.2.58_linux_arm64.tar.gz"
      sha256 "8ee87a277784f836ad6734ef08dc8630457365e613a2795f4a82f78b2d255f7a"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
