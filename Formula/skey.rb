class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey-wip"
  url "https://github.com/romanjoffee/skey-wip/releases/download/v0.0.4-test/skey_0.0.4-test_darwin_all.tar.gz"
  sha256 "9b99ad2c7f0d0bc9217b73cb39b63ef6e921ce1d1e10db74c89e7f5d4c25bc3f"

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
