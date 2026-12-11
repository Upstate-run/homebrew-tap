class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.62/upstate_0.2.62_darwin_amd64.tar.gz"
      sha256 "9980b150f9a6623cc5832f713e050dfcb7584d937ad712dc27a636b516639699"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.62/upstate_0.2.62_darwin_arm64.tar.gz"
      sha256 "14f41f125f664bb86adb432df376535bbeb1fa0837dc8484a23cd43e2a70da34"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.62/upstate_0.2.62_linux_amd64.tar.gz"
      sha256 "b49ec8d0687472b438101e59d8809e173e671b415dc0dd7c54e0cf0371dbd484"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.62/upstate_0.2.62_linux_arm64.tar.gz"
      sha256 "1caddaaa0d640307829daf7e6a818c33d31bdce9d5929d5033cb83bf6b538d0d"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
