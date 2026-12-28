class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.111/upstate_0.2.111_darwin_amd64.tar.gz"
      sha256 "79cb728a8de548d2b6a0cc35a95e3c77c0e4eeb61b527842b019a75102cc9cd9"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.111/upstate_0.2.111_darwin_arm64.tar.gz"
      sha256 "bc540dc6ce1ca23be321d5d4ea64074a52a8d4139b150d15ff8cdaa3927f5cd9"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.111/upstate_0.2.111_linux_amd64.tar.gz"
      sha256 "4774129f95aa545e59c826a2bf6de602eaff55db1fba06bc76e2145584525b60"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.111/upstate_0.2.111_linux_arm64.tar.gz"
      sha256 "8a51422079f3dffeec49d3cdd0b35b75208e5ee1565fa8e2565f2e2e29807198"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
