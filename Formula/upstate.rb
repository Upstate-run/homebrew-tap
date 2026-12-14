class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.69/upstate_0.2.69_darwin_amd64.tar.gz"
      sha256 "bed4694e30d37bda08612e77575ba6dc3a55d424d5a4706c8030f11a63028809"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.69/upstate_0.2.69_darwin_arm64.tar.gz"
      sha256 "f8cbba414db618ead1fd1ba9eeed1d1056f5569df188384802fd9260857bdc6a"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.69/upstate_0.2.69_linux_amd64.tar.gz"
      sha256 "9c1d129b39d9718677e6aedb15a7a8ea0cd88966975e9c1b5a10941d1ada4d7a"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.69/upstate_0.2.69_linux_arm64.tar.gz"
      sha256 "7a3ba586cf77edc8d0dfe1c2baa901d3f8b6b063f0396ce4b3a79560377399dc"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
