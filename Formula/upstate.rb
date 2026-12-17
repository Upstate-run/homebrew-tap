class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.76/upstate_0.2.76_darwin_amd64.tar.gz"
      sha256 "890a0658b60b87391f42aab36be3d3511cbe8808637804bdd6e022a5a5f318f2"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.76/upstate_0.2.76_darwin_arm64.tar.gz"
      sha256 "e677575a3a73834a031ebd0afffa9a79d7a51f8a3d1e213aa4eb48407a466c12"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.76/upstate_0.2.76_linux_amd64.tar.gz"
      sha256 "6fa038fc6e1824a3bd4a6ec6f9d96a489fbebcd403da199d858b1ad47c0fcd2a"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.76/upstate_0.2.76_linux_arm64.tar.gz"
      sha256 "8946ca4887b87ae9ee4d172ee5d2a04fbae930ecb6a544dd2e23e7bcf1fd5a9d"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
