class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.55/upstate_0.2.55_darwin_amd64.tar.gz"
      sha256 "675c6583291a5532fd0b0d752c121cdfc599c237031f1d7be841f8c7d8861434"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.55/upstate_0.2.55_darwin_arm64.tar.gz"
      sha256 "2755f4027cc05f2e43b678d4e1c392dcb7bda05d112346e08d5de36c544d6217"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.55/upstate_0.2.55_linux_amd64.tar.gz"
      sha256 "359ee5a7550e03514f7d2d96507dd5a56470e5d1fdc812ab8920bc0dd41780a6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.55/upstate_0.2.55_linux_arm64.tar.gz"
      sha256 "6fab67aa1dd0d820bcb785c15b21c7fa0bae6ecbcf67d703d08183f2faa78c45"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
