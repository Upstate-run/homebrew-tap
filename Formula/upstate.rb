class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.56/upstate_0.2.56_darwin_amd64.tar.gz"
      sha256 "1c6ea42f41ab23d5898e7415e97f4d7461e8e5e960091903cf3f1be8b0b20b37"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.56/upstate_0.2.56_darwin_arm64.tar.gz"
      sha256 "42b28e2690eafcbfc53512942743ac307256f21a1ea7f149e697b6c5fcb97fcf"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.56/upstate_0.2.56_linux_amd64.tar.gz"
      sha256 "6a62710712378e12aa95b1b31a395fe0c338fb132e7a9cdb2034eac37ce90d02"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.56/upstate_0.2.56_linux_arm64.tar.gz"
      sha256 "a2982e92916b7cf2463f3452e57debd8b70a5dac3383cc2fb55448fc5b4361b4"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
