class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.120/upstate_0.2.120_darwin_amd64.tar.gz"
      sha256 "394fccae037b8dcdc1e18ba3fb04097efe7965ed64158c02c90eed2a758ef0a6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.120/upstate_0.2.120_darwin_arm64.tar.gz"
      sha256 "24557bc8ee127983bd7d8f81127b14823a55523cce2e485b915ec94e2688b4f8"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.120/upstate_0.2.120_linux_amd64.tar.gz"
      sha256 "8e62c260d41c79dfca4840699af6f2587892ed41e6602585f19731f228f8eef8"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.120/upstate_0.2.120_linux_arm64.tar.gz"
      sha256 "7f484e024008265b355dafe3a0e254bfe1ab3f02a5630be8f5addb82c7df565f"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
