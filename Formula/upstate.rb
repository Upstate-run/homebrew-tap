class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.60/upstate_0.2.60_darwin_amd64.tar.gz"
      sha256 "570c41e3f746b8ab03ddb808498a21f5a8c51ce7533839ac72287d46a727ad14"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.60/upstate_0.2.60_darwin_arm64.tar.gz"
      sha256 "4cbf4623d467c2bf1ba139f6e52095b815202b1caee829dda959e8b1b022e51d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.60/upstate_0.2.60_linux_amd64.tar.gz"
      sha256 "505df0d7e5cf31ecce1da8c6e53e8bb541489a3ea6e75187b8e8dbeaaab6e3be"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.60/upstate_0.2.60_linux_arm64.tar.gz"
      sha256 "19c8eb658252da6a2550315d30d7d69c84d4c520ff8dc3ba20ddf97d46947525"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
