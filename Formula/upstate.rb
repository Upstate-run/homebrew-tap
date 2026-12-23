class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.91/upstate_0.2.91_darwin_amd64.tar.gz"
      sha256 "9dec83891d78953406f4efcab3fdd9612b1c469dde4d0015bd17b2f27b1d02cc"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.91/upstate_0.2.91_darwin_arm64.tar.gz"
      sha256 "0e2981c5a20286dbaa7f4ed61dc5a9df62a1198a1fd4abf3e081ff267d2df4e0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.91/upstate_0.2.91_linux_amd64.tar.gz"
      sha256 "adc462b26ac382174aa6f6c8430d36ce806161516bd147fd26451ad0022b1957"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.91/upstate_0.2.91_linux_arm64.tar.gz"
      sha256 "5c3ea051cfb438cc54d32ef923af5a7ff49ebb11b7497c7601ff2c4b483b92c3"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
