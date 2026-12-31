class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.119/upstate_0.2.119_darwin_amd64.tar.gz"
      sha256 "74b44c9f6ff66c427b7f1b3c9f217d7c70096098af5f77b3e9c60b47501cd753"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.119/upstate_0.2.119_darwin_arm64.tar.gz"
      sha256 "0f63bb9097942d3404018ef88614972c3d83ff8471ea1d6c55c0e960b1a81e04"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.119/upstate_0.2.119_linux_amd64.tar.gz"
      sha256 "229afee05a6809e1bc94413d59df002d6cd3e2494d4bba50b8039467a6d49495"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.119/upstate_0.2.119_linux_arm64.tar.gz"
      sha256 "e6a839c2b14c12037710a3fcfd0e696c5d77675713ec9ce5498990d0f6b9e1d1"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
