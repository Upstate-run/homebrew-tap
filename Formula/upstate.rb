class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.116/upstate_0.2.116_darwin_amd64.tar.gz"
      sha256 "08a323c3005ef4af3ff195adcf7f266349a4650ea966d6c527bf5bdd03fb297c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.116/upstate_0.2.116_darwin_arm64.tar.gz"
      sha256 "7e975c3b49c016b80a70ad5adde34e4fb3bc157f3ae3571a0d5e4212e17f67ab"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.116/upstate_0.2.116_linux_amd64.tar.gz"
      sha256 "10ae8e00b4510ebfab1ac56ee811367f92e09eb03edfa7a9d3d61e1a477311e0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.116/upstate_0.2.116_linux_arm64.tar.gz"
      sha256 "be9c5c1f5c41be61105fefca059f32880ee73ceaa2f9b5d4c2995578f5e7225d"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
