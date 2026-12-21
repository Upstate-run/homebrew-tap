class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.83/upstate_0.2.83_darwin_amd64.tar.gz"
      sha256 "8acac4ab2dbee36af16e1d7dbefb292e1e4db44435287fb937504014fa4025d7"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.83/upstate_0.2.83_darwin_arm64.tar.gz"
      sha256 "08b648a8816fa33450787a888cbf1cf2a271fcf7f69b10a3be819461e4077d5e"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.83/upstate_0.2.83_linux_amd64.tar.gz"
      sha256 "7713ad20df65a2a099459b8c5b8f66794766620d4d35123db05718dc89c157a4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.83/upstate_0.2.83_linux_arm64.tar.gz"
      sha256 "2c37b9e1d8a0dc52190cebe7f38105e97956b51a01c404d4c6debf2b33f9016e"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
