class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.74/upstate_0.2.74_darwin_amd64.tar.gz"
      sha256 "0f5001fd20cee0707a9bd5fe5c9509733e74f499a0674de22e1cfaa8aea3c1c4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.74/upstate_0.2.74_darwin_arm64.tar.gz"
      sha256 "b191abc79d95ee086e767b24639052782b0dc3d15597b7371fbf2e249368ce4d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.74/upstate_0.2.74_linux_amd64.tar.gz"
      sha256 "b597760858fbf269741cb1b42c98d3b0f3b39679dd304c3dae2c88b3ae0308f5"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.74/upstate_0.2.74_linux_arm64.tar.gz"
      sha256 "01a6458ca0f3e82019078c8d23cf800979bd3dab846eba72b354833590b0d3aa"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
