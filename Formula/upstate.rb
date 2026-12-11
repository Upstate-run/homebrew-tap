class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.63/upstate_0.2.63_darwin_amd64.tar.gz"
      sha256 "6dee3761a68cbc618747b7128fa593cd5d90e563b0fa3adc4a21ba7dbadde21e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.63/upstate_0.2.63_darwin_arm64.tar.gz"
      sha256 "7ef82a3a9ee6e43a21cab9d95ac9defecf3be66f548c315a941e7dd71aff5f78"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.63/upstate_0.2.63_linux_amd64.tar.gz"
      sha256 "8a9f888807e4bb2b2c5cf1e022578863dfe7d43664f3e4a940daa04bb428c7a1"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.63/upstate_0.2.63_linux_arm64.tar.gz"
      sha256 "456dc4ff71448b94a7690102ce318cbae63bad628700415a88d5b7c9910cac5b"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
