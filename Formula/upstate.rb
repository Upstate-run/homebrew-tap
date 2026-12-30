class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.114/upstate_0.2.114_darwin_amd64.tar.gz"
      sha256 "b90538d4c8555384c6e272263ba0b8e4fb971352b2174e34aa69a7934f03718e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.114/upstate_0.2.114_darwin_arm64.tar.gz"
      sha256 "7a7c9c349b4e64d8fb1498ac024538618fb87f1feaf63fe5191e49db3842e803"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.114/upstate_0.2.114_linux_amd64.tar.gz"
      sha256 "f3177a289a16d2f05f16a81995a93c6a5333cb6db254e8039977759ca01d2989"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.114/upstate_0.2.114_linux_arm64.tar.gz"
      sha256 "f2e65c00aff2c0864ec6107d4e5c8cf8de416e1898642ce91f5031cb095331a4"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
