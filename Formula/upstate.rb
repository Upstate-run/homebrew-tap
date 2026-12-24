class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.98/upstate_0.2.98_darwin_amd64.tar.gz"
      sha256 "748f6f6372aab8c0daa262f19a2518d68da15b92cd0b4fe6f763faca9d38bb15"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.98/upstate_0.2.98_darwin_arm64.tar.gz"
      sha256 "c39ef7095c64ce453ec43e92952433387452240ca76adf344d4b546b91f9848e"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.98/upstate_0.2.98_linux_amd64.tar.gz"
      sha256 "b76dd53c37fa8ceac44382e2df7121110d9e68e673c4bf5392c89c2bbfe889e4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.98/upstate_0.2.98_linux_arm64.tar.gz"
      sha256 "428fdb6f59b9f17d787109c2e9d700bc531d9454a16202007f91224a4b95351f"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
