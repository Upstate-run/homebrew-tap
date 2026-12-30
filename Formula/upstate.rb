class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.115/upstate_0.2.115_darwin_amd64.tar.gz"
      sha256 "7f04a72b4de5a34b9fffcc49f79c1b06469a3d8ab652c4623d04da126a48cad4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.115/upstate_0.2.115_darwin_arm64.tar.gz"
      sha256 "f6830345be9bd3236e5fd47f4492c7a60c239fec1005efc70e17051cb2c50feb"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.115/upstate_0.2.115_linux_amd64.tar.gz"
      sha256 "beb56be63d52851a6d95095abdb7b9a91e638f3d8c29a7e218f687908a29a3d2"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.115/upstate_0.2.115_linux_arm64.tar.gz"
      sha256 "b373f34e2c2364bf30deea6facc5f901baff8b71073a9d5c7d5c350d889cea83"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
