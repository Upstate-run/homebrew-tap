class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.68/upstate_0.2.68_darwin_amd64.tar.gz"
      sha256 "df9ae74dd6712562a7309e45eed6a18867d1d2c138e67e899325671f306fcc4e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.68/upstate_0.2.68_darwin_arm64.tar.gz"
      sha256 "2dd1a61d09137f9a3d648f4ead93df3d4c711cd919bda8ee88de56060399a41c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.68/upstate_0.2.68_linux_amd64.tar.gz"
      sha256 "cb99ae00ee30cf12db809b7e47677cee048f9727fbbc28c01a19e2cc0cfb0068"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.68/upstate_0.2.68_linux_arm64.tar.gz"
      sha256 "a67ee95a9c255db8b8b7f418e482619e2b6cf820b10ed19dd78687e385e7f49b"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
