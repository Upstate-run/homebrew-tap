class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.52/upstate_0.2.52_darwin_amd64.tar.gz"
      sha256 "dfd7bd5676e65a0169301fd540e8b70b4c111667e9f7d5ac784b42da2b492190"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.52/upstate_0.2.52_darwin_arm64.tar.gz"
      sha256 "238a7a83e3589f96ab01f02e84e895bdd2342dddcbcb9ff2bf8a03ad57ce34ba"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.52/upstate_0.2.52_linux_amd64.tar.gz"
      sha256 "c504de7012e1c9b1acb66daae85efa6413574c61f2a0069ce5d8579b3897f0c5"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.52/upstate_0.2.52_linux_arm64.tar.gz"
      sha256 "007f3fd9e014e427ce31cab2b3501e6b1563c705a71c1e4749e4687c91d5d4d0"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
