class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.95/upstate_0.2.95_darwin_amd64.tar.gz"
      sha256 "6de53165fec3972f5ffbb741cfa435c0a93c8c4435b10cede1ade1b094cc66d0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.95/upstate_0.2.95_darwin_arm64.tar.gz"
      sha256 "7f0af5d4b930a275bac9cb61668f281faaa9cd89a86deaeb81c5eec59624f66c"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.95/upstate_0.2.95_linux_amd64.tar.gz"
      sha256 "2c2242a07bccc40d68c67102ec9b499bb4545a297160c89430e643bb713978d5"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.95/upstate_0.2.95_linux_arm64.tar.gz"
      sha256 "4934bea98e54432bb9bb4c46f50bd0163fd3d35b6aba7be8773b7ca79d263ff4"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
