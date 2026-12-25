class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.101/upstate_0.2.101_darwin_amd64.tar.gz"
      sha256 "5ac05e3e92d8f3f6b8250c5603d8c83d76003b03cec11cbd5b114ad748c4db1a"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.101/upstate_0.2.101_darwin_arm64.tar.gz"
      sha256 "6039020b33beb1f797e6e6332a996732cf7380280ad08a3b42b2313e580139c7"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.101/upstate_0.2.101_linux_amd64.tar.gz"
      sha256 "efd999d33b5fe58f4a2ed5c412032eb71b7665bd88ea1ea76f09af5e927f7754"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.101/upstate_0.2.101_linux_arm64.tar.gz"
      sha256 "09ee9d8e227d95ebcd6183ca8cbd64ae38d83e6278adf43419087576f3d5f5a3"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
