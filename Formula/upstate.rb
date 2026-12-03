class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.54/upstate_0.2.54_darwin_amd64.tar.gz"
      sha256 "b5b801ec870cd4be053ebb595acd30cd1142b8f5c739bd819ef4af7be218d049"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.54/upstate_0.2.54_darwin_arm64.tar.gz"
      sha256 "ef093c8017f28e4e49a29b87a9726291fd099e529ef7edf94c509dd8f2ee4054"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.54/upstate_0.2.54_linux_amd64.tar.gz"
      sha256 "004aab166d7bb7fc5dc2f3a96c0e7ee7172a1d95f5d28a826f91c2cd721cab5d"
    end
    on_arm do
      url "https://github.com/upstate-run/cli-releases/releases/download/v0.2.54/upstate_0.2.54_linux_arm64.tar.gz"
      sha256 "a07ed971c90b5add8d7b60604b80257d9a42abce216c7c6cff68e96d78a758cb"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
