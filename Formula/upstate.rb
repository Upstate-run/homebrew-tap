class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.94/upstate_0.2.94_darwin_amd64.tar.gz"
      sha256 "7090d9f688bbbca72b28c486c061552bd5e4986b15b7d7190939336d19592447"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.94/upstate_0.2.94_darwin_arm64.tar.gz"
      sha256 "5a06499eaab6d5b06378a5710b13ee0e28f83d20521b386a81449f3b25f47560"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.94/upstate_0.2.94_linux_amd64.tar.gz"
      sha256 "bd0d1ee04d5d9941bec6e7f65f2e1e1a43dc46f909bd53943ee2c6382c9a41c4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.94/upstate_0.2.94_linux_arm64.tar.gz"
      sha256 "fc61c430c4507e6120fb0843f2da906caf87829fc1304ce5673af5bf2b3b4202"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
