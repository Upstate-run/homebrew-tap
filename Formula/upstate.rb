class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.84/upstate_0.2.84_darwin_amd64.tar.gz"
      sha256 "b80ffe70dd5eee14481f324795b3e69cfb5c780657cfe3781d36e5f8caec3829"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.84/upstate_0.2.84_darwin_arm64.tar.gz"
      sha256 "27b3c137baf1cc9a4dfcc575146a5cd38558f5acc760455e1da7379b6753d795"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.84/upstate_0.2.84_linux_amd64.tar.gz"
      sha256 "41b11a74aef665cff338543324459d74bf4ce44cc03ef44b91b349009b4b4fde"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.84/upstate_0.2.84_linux_arm64.tar.gz"
      sha256 "5c95d1f6718119d799ee97e3ba133357b9757ece571e0f84995aab49dab32059"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
