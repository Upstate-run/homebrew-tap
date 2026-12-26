class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.103/upstate_0.2.103_darwin_amd64.tar.gz"
      sha256 "378049f4f89bf2c7f08dceba5ad2155fa4a98e177f04e0f777fd2c9fcdbd853c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.103/upstate_0.2.103_darwin_arm64.tar.gz"
      sha256 "89eec57df1321c9deb6db36b13afb51609adc10741f18a7f71cac381fd32b4e0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.103/upstate_0.2.103_linux_amd64.tar.gz"
      sha256 "8ff4d8f84e609b2e4dbb416e25a3192164b2d2f0b50a9d45c89c472d5cf2e962"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.103/upstate_0.2.103_linux_arm64.tar.gz"
      sha256 "5f98af8d4b2749563a1e886aeb4a1a37aa5ed98ff5aa55b40094b2e50e5737c0"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
