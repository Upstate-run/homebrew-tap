class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.79/upstate_0.2.79_darwin_amd64.tar.gz"
      sha256 "260d7aa7ed7202fa208ffc6b43dfdd16b97088300ea8780623733b078b5bc7a2"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.79/upstate_0.2.79_darwin_arm64.tar.gz"
      sha256 "017064af2eaeb2dec0fb8132f9f1ad62a94d1d5fb8b78bae6ea9fd0d8bcacb32"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.79/upstate_0.2.79_linux_amd64.tar.gz"
      sha256 "a926761003d9d0a30a579f05f222721bdbfd371213bdd49657d22523440b0ec0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.79/upstate_0.2.79_linux_arm64.tar.gz"
      sha256 "c62c5357331efee2065a11573d074702d2374920bd365cfe2b4ce49a1dbc7268"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
