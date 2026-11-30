class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.42/upstate_0.2.42_darwin_amd64.tar.gz"
      sha256 "d756f23c10edc817dc680fdedc69be84bb53c9f64cc30f94ac736b13ec598d86"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.42/upstate_0.2.42_darwin_arm64.tar.gz"
      sha256 "9b229c2c113850fc4f4d0bbcfc6eb6470a6116efb81b61a30ffa65470fbbccf2"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.42/upstate_0.2.42_linux_amd64.tar.gz"
      sha256 "2ab4fe638e650a3efa75bba9d9c5b6d71cf68d33a60b36119fe265093ad5ea93"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.42/upstate_0.2.42_linux_arm64.tar.gz"
      sha256 "b6fdc754d29b438ea42700f8c83590e845e67b1d612c131050bf3235f94d0d38"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
