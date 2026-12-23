class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.88/upstate_0.2.88_darwin_amd64.tar.gz"
      sha256 "1cc37a85c0a527c2f382b186149aea5be68d4a719671b95e85bd0d7fe2e39623"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.88/upstate_0.2.88_darwin_arm64.tar.gz"
      sha256 "6a068c8a34ec1a9c9a136cb6b4c526557e196334a62708f1bcf15169ede40489"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.88/upstate_0.2.88_linux_amd64.tar.gz"
      sha256 "0220800df1a280c788ab2a977a6de9d177b45951b5215cf6f1b84e1da5a31b95"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.88/upstate_0.2.88_linux_arm64.tar.gz"
      sha256 "8b2f34c6dae2ab88aece60c7f63cf6c2afd3463a2314c41a35ded99ef27fe5d6"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
