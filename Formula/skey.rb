class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey"
  url "https://github.com/romanjoffee/skey/releases/download/v1.0.2/skey_1.0.2_darwin_all.tar.gz"
  sha256 "1bcc73b6090ca8687e7104f4e46dd55662067a38fb9a8ff54cb718a11ce77d44"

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
