class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.102/upstate_0.2.102_darwin_amd64.tar.gz"
      sha256 "036a23d7b56c269cdc8d70584f5b3c7bacddabbd1fa8c8a7694d29a941937b8d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.102/upstate_0.2.102_darwin_arm64.tar.gz"
      sha256 "0cee8dac3b8304c933f75806514c791c9c097b134203e820e048e8fdfa8b33c3"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.102/upstate_0.2.102_linux_amd64.tar.gz"
      sha256 "532cd53f59149ebeb6cd5ba37a8102d5c561a3608de79b2cd2f012d7fa6c5d8a"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.102/upstate_0.2.102_linux_arm64.tar.gz"
      sha256 "b9578faf66ed4878c8a1b15fc3188ef8d6fb1a28022507047a7edaa4ff1524b8"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
