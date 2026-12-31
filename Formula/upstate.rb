class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.117/upstate_0.2.117_darwin_amd64.tar.gz"
      sha256 "15ff2b9735805de248bc1e29c16558efc5daa936b27b83d5126c6b3627f4b3e6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.117/upstate_0.2.117_darwin_arm64.tar.gz"
      sha256 "27dc06b998c3fa847a113db89d17bf26c559701262e7018d6ed80a1f2d54e99c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.117/upstate_0.2.117_linux_amd64.tar.gz"
      sha256 "5f449fbc3eae634adf75acfe72b7bfa0b7edbb9ec02b3d8d96d6a9da0907a2f9"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.117/upstate_0.2.117_linux_arm64.tar.gz"
      sha256 "d57a905b4a8867f148016b29a7dbf25c4194339836d0fdcb798bdd6660b9e92d"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
