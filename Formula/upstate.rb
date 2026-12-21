class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.82/upstate_0.2.82_darwin_amd64.tar.gz"
      sha256 "ca67cf7a12e788fe1d3ef27e106a90ee46b73d38549beab3befe9e513a1a8387"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.82/upstate_0.2.82_darwin_arm64.tar.gz"
      sha256 "54e8ea1d04c94ca7b8d0b78e8dcbe9c833d9e598524f8b27a6600c5bf1e22810"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.82/upstate_0.2.82_linux_amd64.tar.gz"
      sha256 "4a70740f2ee95103bdf968cc7dc6ef3c95413c0cfd19d4b9ba9689815c96e229"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.82/upstate_0.2.82_linux_arm64.tar.gz"
      sha256 "ec42df936eee9a9c95622853b3ce091241b6d593aa47eaaf1fec58dbfe90da18"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
