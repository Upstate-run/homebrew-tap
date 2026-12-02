class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.50/upstate_0.2.50_darwin_amd64.tar.gz"
      sha256 "50ec0954b05b1fa2c8e6e9529bb744bd7214c8f456d3ec857dcd0f0c4059458d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.50/upstate_0.2.50_darwin_arm64.tar.gz"
      sha256 "0d335a5c535e13d83c33455e333eda4d55bc2c3a1b60fed5a860e98a6f78a518"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.50/upstate_0.2.50_linux_amd64.tar.gz"
      sha256 "2c6b511be9e791ea704bac161fbdaf291859a7d0c52d03fe32c3f6148294cecb"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.50/upstate_0.2.50_linux_arm64.tar.gz"
      sha256 "91b96e6e2ee96742079911d1472092133188c071d335e9c791efce7a92be7037"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
