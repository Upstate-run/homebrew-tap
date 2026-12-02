class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.47/upstate_0.2.47_darwin_amd64.tar.gz"
      sha256 "82c7a04774379be1e88eb3d86ebf81c137916adf0173bcff478aa310dce338a6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.47/upstate_0.2.47_darwin_arm64.tar.gz"
      sha256 "5de771dadfd7bb056bf802b51ea4daff196389f819490963b16711a327dc25ef"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.47/upstate_0.2.47_linux_amd64.tar.gz"
      sha256 "67b31ae5c649a3beb2aeac81b38afeac7804e49d3461857500675a1480e35677"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.47/upstate_0.2.47_linux_arm64.tar.gz"
      sha256 "e745b8a5213b257a03e601f2851287be9dfccaf4f8a849a8639896389cc40e8f"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
