class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.73/upstate_0.2.73_darwin_amd64.tar.gz"
      sha256 "2c0d3af028070948d4827a8c6428629faf2f55ff772c546444397c7e1728b0d0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.73/upstate_0.2.73_darwin_arm64.tar.gz"
      sha256 "625e837e3c7e84449a8349df6ceca7da1e125de66cd7a8ed692f9fc5d279082a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.73/upstate_0.2.73_linux_amd64.tar.gz"
      sha256 "4b2b457e282209469a48350c78ad6bce533ec8df54409942c9387dfeecc85c54"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.73/upstate_0.2.73_linux_arm64.tar.gz"
      sha256 "f07bea5698abae14e63a62bca3700050708b1732a8359e56b4c8a41299dd7bc9"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
