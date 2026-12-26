class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.104/upstate_0.2.104_darwin_amd64.tar.gz"
      sha256 "961f9adda4fb5d5f285c3444dc44b1ea2eb9fbb04042bcca711145c7508a701e"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.104/upstate_0.2.104_darwin_arm64.tar.gz"
      sha256 "716518d6fc59a080ea6c372c4e5956f451184b6e9294a051c4471df90f1fe108"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.104/upstate_0.2.104_linux_amd64.tar.gz"
      sha256 "632fc171754ee2f21d2f0aef462720f688e7510380d82fafb17e7c09de92e9d8"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.104/upstate_0.2.104_linux_arm64.tar.gz"
      sha256 "46dd87ed590e7a6e05e45848b77ed595db8efe61698786d5c50353e2de307ecc"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
