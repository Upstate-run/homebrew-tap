class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.100/upstate_0.2.100_darwin_amd64.tar.gz"
      sha256 "30df00a498e32f4f58430d23fccc16ba15138c4ae2afb93b683f6e02e047f4cd"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.100/upstate_0.2.100_darwin_arm64.tar.gz"
      sha256 "09d93b35a8e12d1b801edc27b9599bf99d7eca296f94ccc90a3ade00975e26df"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.100/upstate_0.2.100_linux_amd64.tar.gz"
      sha256 "2c9359833b09d083c588a758700ba0f8020de4e83bab58a49cc727dd488d926a"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.100/upstate_0.2.100_linux_arm64.tar.gz"
      sha256 "d5f83db988cbacb4c77474ea3ecbd438321345126c82b34dea4e6ec528c9d574"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
