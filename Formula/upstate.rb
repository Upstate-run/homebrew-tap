class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.77/upstate_0.2.77_darwin_amd64.tar.gz"
      sha256 "566cff2b44b63ce96c2efef3c50a4532eccdf98b5c3ae2c1f49806b0eaf2106b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.77/upstate_0.2.77_darwin_arm64.tar.gz"
      sha256 "afb928710ff3c225d400546b1cc9961c2978cbbe059b2efca69f197c99e8e001"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.77/upstate_0.2.77_linux_amd64.tar.gz"
      sha256 "8ad040f39c002fdbc73b85a89726f7617ed504b426ac9104961566b01312498b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.77/upstate_0.2.77_linux_arm64.tar.gz"
      sha256 "2bf7630cf5e523c18c2991d299548960940e82f306ab156be9c09b4e5d445caf"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
