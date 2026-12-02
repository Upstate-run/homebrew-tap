class Upstate < Formula
  desc "Deployment Receipts for Kamal production"
  homepage "https://upstate.cloud"
  on_macos do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.49/upstate_0.2.49_darwin_amd64.tar.gz"
      sha256 "f06dbb3314d05c81b1235b79514a78aae9adc87de27a6f633d99b5ad92bd3726"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.49/upstate_0.2.49_darwin_arm64.tar.gz"
      sha256 "832dcc02b1f62d8e5eb271be1aec03e94d170e23832167af7f007477910f35b6"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.49/upstate_0.2.49_linux_amd64.tar.gz"
      sha256 "e5e9e9c439069f7e110c940fa8950fd7dc75e4d6a13bb2a265c6412ca7a21cac"
    end
    on_arm do
      url "https://github.com/Upstate-run/cli-releases/releases/download/v0.2.49/upstate_0.2.49_linux_arm64.tar.gz"
      sha256 "68e131f4c3864b440f72f08cc77a685cdda68d0b71d518f3048b824d90cda0d1"
    end
  end
  def install
    bin.install "upstate"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/upstate version")
  end
end
