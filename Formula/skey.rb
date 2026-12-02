class Skey < Formula
  desc "Store secrets in the macOS Keychain instead of .env files"
  homepage "https://github.com/romanjoffee/skey"
  url "https://github.com/romanjoffee/skey/releases/download/v1.0.1/skey_1.0.1_darwin_all.tar.gz"
  sha256 "f43046469795e91fdb43a174743c012906734cb9302be700cb02506ca203d9ee"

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
