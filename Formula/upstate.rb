class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.90/upstate_0.2.90_darwin_amd64.tar.gz"
      sha256 "5f0119e39375b885eb602bb3df72c0a356bb1ecab8e4594e3cf4a19ebd4bddbc"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.90/upstate_0.2.90_darwin_arm64.tar.gz"
      sha256 "f7275b3d854b66652e79573dbed7b4d84ae93eed7f167056da36d68173e8a059"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.90/upstate_0.2.90_linux_amd64.tar.gz"
      sha256 "f9a27933e3e74c852abb961a22ca6ffc20e10d2c1a9d90343776beeed21f5a80"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.90/upstate_0.2.90_linux_arm64.tar.gz"
      sha256 "fecf515f8dff561dffb0ceafafe9ee36694a305d453601709da0c1cc4e4ce90c"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
