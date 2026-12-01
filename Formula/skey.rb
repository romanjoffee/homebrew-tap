class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey-wip"
  url "https://github.com/romanjoffee/skey-wip/releases/download/v0.0.3-test/skey_0.0.3-test_darwin_all.tar.gz"
  sha256 "f781e6fb7e096c23210de8ac4d18566a1c6a5f45868ed05885028d4378c488a2"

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
