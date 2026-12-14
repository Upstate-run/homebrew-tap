class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.71/upstate_0.2.71_darwin_amd64.tar.gz"
      sha256 "553cb0d76b2e84863fc23d4fad64aa054fafbdc54d95186388c8159e84e4d536"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.71/upstate_0.2.71_darwin_arm64.tar.gz"
      sha256 "69f38a7f83430b8a737c44e063ba4685e496cf6fefbc06aed262bf07f41188bd"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.71/upstate_0.2.71_linux_amd64.tar.gz"
      sha256 "c9668eb02d7ecedbf8a9c90283b0bee3d0b1ddf40729c5ca3998f435bdcfbbcb"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.71/upstate_0.2.71_linux_arm64.tar.gz"
      sha256 "ed277bab365bf0f913a1a601783b6e8c0853c754ce6a51d22075e9c56f029331"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
