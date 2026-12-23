class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.93/upstate_0.2.93_darwin_amd64.tar.gz"
      sha256 "37f31955883e749df638f4b34c2834faa68a20ff09ab8bc615bfb8cb1751e2ca"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.93/upstate_0.2.93_darwin_arm64.tar.gz"
      sha256 "acfcf366a4f070949fe41754570a8197ec2bdc264dde79ea5341db238dd00d89"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.93/upstate_0.2.93_linux_amd64.tar.gz"
      sha256 "f06b15dd6b18c3c03a83d9a825cee5615b8aaf730b415d60bc075a4c9610296f"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.93/upstate_0.2.93_linux_arm64.tar.gz"
      sha256 "396469f3073f51878d8bf799e39fc6f296ccbb2ab9aaab0016ecfc4150ffaa1e"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
