class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey-wip"
  url "https://github.com/romanjoffee/skey-wip/releases/download/v0.0.1-test/skey_0.0.1-test_darwin_all.tar.gz"
  sha256 "d3c55d17d2e1e0fa414e24c4e44823a6cef2638f2fbc6e398175784d7ad37c68"

  depends_on :macos

  def install
    bin.install "skey"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skey version")
  end
end
