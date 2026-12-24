class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.99/upstate_0.2.99_darwin_amd64.tar.gz"
      sha256 "837341e7a19231ac12865b49437ea2a46dd97001510b6214d7ba79875ac51127"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.99/upstate_0.2.99_darwin_arm64.tar.gz"
      sha256 "94966987369bfc0d5dd014219f90a3dffca395b3e827ff01ea6a84908784e259"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.99/upstate_0.2.99_linux_amd64.tar.gz"
      sha256 "0fd6cadae875a5e70c1955f88addfcf89bde3e9cd19d77b79e3c01ccac7317a9"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.99/upstate_0.2.99_linux_arm64.tar.gz"
      sha256 "452f7add07fda5fba53376f8143e4c81770df10a100821365c90ead869e1ec56"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
