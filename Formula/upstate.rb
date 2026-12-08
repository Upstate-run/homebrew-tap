class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.57/upstate_0.2.57_darwin_amd64.tar.gz"
      sha256 "55be2823e4d2f0afdb95c26c80693b648141efa2523411a703bb8e662bf69a6c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.57/upstate_0.2.57_darwin_arm64.tar.gz"
      sha256 "674b36e4567712adea12c0bad09d2962e6e30d89a403ed45d648074bde14dd50"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.57/upstate_0.2.57_linux_amd64.tar.gz"
      sha256 "25340ce1a57bc9f373c9a12e40b7e06f6c15a3cc76eb78489b2238eb05279317"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.57/upstate_0.2.57_linux_arm64.tar.gz"
      sha256 "2150e8be554d5d5074a311a3b6503a7cd91a33b7e884df7e21f7d4db1e9daf68"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
