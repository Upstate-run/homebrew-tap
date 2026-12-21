class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.81/upstate_0.2.81_darwin_amd64.tar.gz"
      sha256 "d165255d47eb39c42e74e2f11069562ab45edca5131b8964052ec692e14499f6"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.81/upstate_0.2.81_darwin_arm64.tar.gz"
      sha256 "5c7eb0ee1f05b39805d85868769be289fdae5ee8d60a1a2d52f1e50d4941145d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.81/upstate_0.2.81_linux_amd64.tar.gz"
      sha256 "e95875e54be21b7dbc025201b50065bc00c119d5461a25532446fb4c7d35f429"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.81/upstate_0.2.81_linux_arm64.tar.gz"
      sha256 "f6a7203e2ad171497488b493fa70e0b22b5d05e47000b201a668bb3321dc0211"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
