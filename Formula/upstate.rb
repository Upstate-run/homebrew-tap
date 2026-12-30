class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.113/upstate_0.2.113_darwin_amd64.tar.gz"
      sha256 "27b2723e0dcef821f469c94e7c767ca00b98753a204636defbde28e3cc42809b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.113/upstate_0.2.113_darwin_arm64.tar.gz"
      sha256 "1835fbde546eb18e9c7626a0f4def66eee958d0d6d519d04a809ce4b22ee0e51"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.113/upstate_0.2.113_linux_amd64.tar.gz"
      sha256 "11fe3d4c6c7967adc984f743908dec7b7b468ec2503ccad72107b0e794660bf1"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.113/upstate_0.2.113_linux_arm64.tar.gz"
      sha256 "4b5a01f7b08b0937abf696253bd92f22267164537cefd91ed2c9afdbfc93e55f"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
