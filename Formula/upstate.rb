class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.78/upstate_0.2.78_darwin_amd64.tar.gz"
      sha256 "ef9b3b2a7c568982ec985c539b1ee458b6f6291d5ec5c9ee585953538f3d758d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.78/upstate_0.2.78_darwin_arm64.tar.gz"
      sha256 "b972ac968f6568fe35e0f1d4cb0371ef2e71f05c7888daca86fdfb48ff739d13"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.78/upstate_0.2.78_linux_amd64.tar.gz"
      sha256 "53a6524dff571eac89ab4843a30fb3cc75c1edc2af295313136a5a838d8cd0b4"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.78/upstate_0.2.78_linux_arm64.tar.gz"
      sha256 "73dfdb45d2c8d0379136883ea4142ca9f699c48e5aa80e9dfd8e57382eb4a5cd"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
