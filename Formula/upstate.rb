class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.110/upstate_0.2.110_darwin_amd64.tar.gz"
      sha256 "968cb296a8c76e25adbfb98dc5e9211b9b2a66943a40be54029ff57fa3973d9d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.110/upstate_0.2.110_darwin_arm64.tar.gz"
      sha256 "e902698ded5a5ef6ec498cba41996fb73523cd05fc0dcbeaba142d6dee6082ff"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.110/upstate_0.2.110_linux_amd64.tar.gz"
      sha256 "5bfc39fafbd3a12d7fc767c9fdbc4d4d6a5a970d8262e00b8912705eddb80a3d"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.110/upstate_0.2.110_linux_arm64.tar.gz"
      sha256 "f06911524799287d04646b83d06aa4611104f178ed3766ae1cfb65950e63b42e"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
