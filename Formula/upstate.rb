class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.107/upstate_0.2.107_darwin_amd64.tar.gz"
      sha256 "9bb5a3010739b02d34a3d8b9d314b314cbfda31d21dcc32ad979bb5a96b7c6e1"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.107/upstate_0.2.107_darwin_arm64.tar.gz"
      sha256 "a1504c94bcec40d20c1f8d461cc5a246673446ac1f65eb65862d078bf5c85fb0"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.107/upstate_0.2.107_linux_amd64.tar.gz"
      sha256 "56477594469c1c237a229aeae324c846ed0778d88b7105055cb9d7529dc9b031"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.107/upstate_0.2.107_linux_arm64.tar.gz"
      sha256 "030b0c92da48297ec10df0a7cf103d124156fa5910388e1f30d85a1cdd7c0e38"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
