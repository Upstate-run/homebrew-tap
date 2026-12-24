class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.96/upstate_0.2.96_darwin_amd64.tar.gz"
      sha256 "6f9bb4a14749e15ed607d73abcbeffd9496ab82402c1936cfc3efd86d054f3ac"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.96/upstate_0.2.96_darwin_arm64.tar.gz"
      sha256 "6114403ae320d755c5d9e39567eb7f7eb406644e33f9aba1ca8309cd4df76477"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.96/upstate_0.2.96_linux_amd64.tar.gz"
      sha256 "3c8a26e7a1221785a18dbddcac141ef4138daa6e4983f3d26c11acf8c994d0d3"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.96/upstate_0.2.96_linux_arm64.tar.gz"
      sha256 "52496f776f9def09d176324fa3f332e812f6f2bf3e267f9bec54efcdde26b1fa"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
