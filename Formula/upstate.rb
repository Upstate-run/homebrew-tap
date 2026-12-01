class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.44/upstate_0.2.44_darwin_amd64.tar.gz"
      sha256 "731389b04b9332580d1f5d7256dd6a951d64b880a94eaa67583f0f372ca69240"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.44/upstate_0.2.44_darwin_arm64.tar.gz"
      sha256 "5099d7977c025d42bdeafa1a6f1a5c3cbf42ab5c2679080136da8f5099a90316"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.44/upstate_0.2.44_linux_amd64.tar.gz"
      sha256 "83adc098a42f2c9480a016c00ed93dce459f5f4ff833ba9498643f49b78320fe"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.44/upstate_0.2.44_linux_arm64.tar.gz"
      sha256 "6a27a0c04cd75db292639cdeb2479f7974e32f9b1f31be81028cb55dd79d2f8b"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
