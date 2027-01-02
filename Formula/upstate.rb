class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.122/upstate_0.2.122_darwin_amd64.tar.gz"
      sha256 "9898846b49c9d3b7b8576ca8a40d1a0ab1aebb948faf8dc4d9cf2311accffece"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.122/upstate_0.2.122_darwin_arm64.tar.gz"
      sha256 "eea58ff8c23ec2bf35bedf6d1542c618abceddfa6a34301c8c71fd33665f9413"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.122/upstate_0.2.122_linux_amd64.tar.gz"
      sha256 "8a7f19a30fa4f0adfb5e8f6dc40f68d328d6f87138807064b7da14692e20d370"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.122/upstate_0.2.122_linux_arm64.tar.gz"
      sha256 "9ed8106e0899c2eb83520426c9bf052932592567fef1d522b02b531aaea72436"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
