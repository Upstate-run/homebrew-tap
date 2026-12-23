class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.87/upstate_0.2.87_darwin_amd64.tar.gz"
      sha256 "50bacdc631f02a4d4821d4efc8939df742c39a1020404e4f0cbef6aa112df4a3"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.87/upstate_0.2.87_darwin_arm64.tar.gz"
      sha256 "953c1139d3c8123c286aeb28651423a60e2d00a99f1cafc4b69602dda814a9ca"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.87/upstate_0.2.87_linux_amd64.tar.gz"
      sha256 "981f0d20160ed5d24005966859afb551663ff9f16e1c8b5a75121d54c89f8647"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.87/upstate_0.2.87_linux_arm64.tar.gz"
      sha256 "9b2072659506c55b7e370d5261336c9b249e90e569942ae69dda5b1ec44cb2c5"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
