class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey-wip"
  url "https://github.com/romanjoffee/skey-wip/releases/download/v0.0.2-test/skey_0.0.2-test_darwin_all.tar.gz"
  sha256 "5aad21415de17c598591f38c1b38f2c3f45b3f17cabe5f0133e60e34a43d82d2"

  depends_on :macos

  def install
    bin.install "skey"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skey version")
  end
end
