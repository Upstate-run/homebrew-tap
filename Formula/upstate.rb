class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.67/upstate_0.2.67_darwin_amd64.tar.gz"
      sha256 "40e19589b7dc8bdf10ae473b740e8df3179525ad4a855559c32f5acce8e5fa37"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.67/upstate_0.2.67_darwin_arm64.tar.gz"
      sha256 "00084742913077d69a74d5f1e9290ad4931f9bf2321b538ae8d509f975e3fc94"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.67/upstate_0.2.67_linux_amd64.tar.gz"
      sha256 "f1bf8224ecfab64caf1c6e4e06a1da3103c747d62a34bc636daec6799b716e84"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.67/upstate_0.2.67_linux_arm64.tar.gz"
      sha256 "03603a97d81bafa5dab8e37370840e3040533b0c51f78765842ae064ee773bc8"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
