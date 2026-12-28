class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.109/upstate_0.2.109_darwin_amd64.tar.gz"
      sha256 "c65d804e9b3783df59bcf936824e7c59703781ed04b938ad75f27799e1038527"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.109/upstate_0.2.109_darwin_arm64.tar.gz"
      sha256 "e547c2afd0bb1d350d6be3690f068b6a4be75046812642a10468918b69e0b614"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.109/upstate_0.2.109_linux_amd64.tar.gz"
      sha256 "4e452452444da558502b3ce508dd813cdcfd125cc2dca631c74a316480294d7c"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.109/upstate_0.2.109_linux_arm64.tar.gz"
      sha256 "9bb675f55e98755a6033b14be309f4cc6b50c90e1d42c8de2935bc8db552ae49"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
