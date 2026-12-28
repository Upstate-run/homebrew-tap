class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.112/upstate_0.2.112_darwin_amd64.tar.gz"
      sha256 "990faf5cb7ff6b5d0eebe31e77358c94be206d307fc384db0c79b90a690789cf"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.112/upstate_0.2.112_darwin_arm64.tar.gz"
      sha256 "6950b0880d1c2f015510f8c1cb692d4666456d7f5afabd06faf4abd0921454be"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.112/upstate_0.2.112_linux_amd64.tar.gz"
      sha256 "eec9633503ad750319bc5bc20630fc21ef9a0f9f57438ac6a9f0119e88d3322b"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.112/upstate_0.2.112_linux_arm64.tar.gz"
      sha256 "85d3beaeb538873241405c07b4326751273120a65e1514975dda411b8b0f60bf"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
