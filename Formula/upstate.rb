class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.85/upstate_0.2.85_darwin_amd64.tar.gz"
      sha256 "2ec3a290655bb83ef29aa7578aca5df5f0d19293230be3c250b2858e0b8e1d7b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.85/upstate_0.2.85_darwin_arm64.tar.gz"
      sha256 "5bfe7f52e90b7596da6b4083abd2450a9f5c984c8ad9ab3e05c9d3e3a5f09f33"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.85/upstate_0.2.85_linux_amd64.tar.gz"
      sha256 "0ad13977d550392c4ad932c26e449562fa8973ab2a7a5617314978dd245ef961"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.85/upstate_0.2.85_linux_arm64.tar.gz"
      sha256 "d79a9c2a1d455c8212d291032953a335825f9bed16e966bff77a2dca6c32086a"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
