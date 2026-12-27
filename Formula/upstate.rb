class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.106/upstate_0.2.106_darwin_amd64.tar.gz"
      sha256 "14a01872fcaf41856bc75dbe16183d1c5a8eb383a90a7217a28eee8e33fc1e21"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.106/upstate_0.2.106_darwin_arm64.tar.gz"
      sha256 "ffbd79aabc073ac42482d15db72b7ec298c5eadf1dc827898ae22ab0a4aa4ba9"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.106/upstate_0.2.106_linux_amd64.tar.gz"
      sha256 "e8018fdd265621b370e07514f849c70395c0191783bdc268778bc23a5b824009"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.106/upstate_0.2.106_linux_arm64.tar.gz"
      sha256 "f0297eb93bd4cdfb339665cacac8766b75148d8bff493c84cae3143dcca5edae"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
