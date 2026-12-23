class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.92/upstate_0.2.92_darwin_amd64.tar.gz"
      sha256 "6fb7fc4c582a0de54b16ae985ef4577fa5addd79c399dea517fcc00ccf9984e0"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.92/upstate_0.2.92_darwin_arm64.tar.gz"
      sha256 "10914615e9ef65af6ec69f9c2e78bd5d264ccfcf883ce3675f320cb9c17219fb"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.92/upstate_0.2.92_linux_amd64.tar.gz"
      sha256 "dd0fdf860b69837a17c83c44dab82186e64786884a9addb019ad3b67deb4749d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.92/upstate_0.2.92_linux_arm64.tar.gz"
      sha256 "619d1d9dcf31c507777505433e0e64977a5c32712650d75de4f37709605779c2"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
