class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey"
  url "https://github.com/romanjoffee/skey/releases/download/v1.0.0/skey_1.0.0_darwin_all.tar.gz"
  sha256 "11921c1e0de6863da1cd4d00649835a7a878b852fe521f5d945d24a7548be438"

  depends_on :macos

  def install
    bin.install "skey"
  end

  def caveats
    <<~TEXT
      To finish setting up skey, run once:
        skey setup
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skey version")
  end
end
