class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.70/upstate_0.2.70_darwin_amd64.tar.gz"
      sha256 "217eae68185a76ba95735c4ee21945ef52429b825110d18974d4bbe21ab99e41"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.70/upstate_0.2.70_darwin_arm64.tar.gz"
      sha256 "612449411124d641bdc0e89f0210cf49765aec41f38440bc31c163462db4f497"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.70/upstate_0.2.70_linux_amd64.tar.gz"
      sha256 "6b8a0d3c76211ed944bc8d1fa38b08aa54c4b88da7772362a05f3eb8fed3e64c"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.70/upstate_0.2.70_linux_arm64.tar.gz"
      sha256 "7b5131473da6a6c27fa877c4b505d7727dc58d542c12b9742744dd0605cd5551"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
