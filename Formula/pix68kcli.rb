class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-darwin-arm64"
      sha256 "22ba2949d85ff19c0b98e5141239c2bab68065578c111a71732f7bc89ebf2940"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-darwin-amd64"
      sha256 "256f673eaf0c6505b6a2c36ba2fe7c5e8578c3bc69eb0de02924dc3fae4af10d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-linux-arm64"
      sha256 "6ae5f4a995364e77b1a2298fcc74c6e920f8261567d77a85a42ba87cdc52705e"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-linux-amd64"
      sha256 "e8466ce295a9cb08aa965ce3941f5a24a71459fde52bdccf75cbd5dbeb2e3c67"
    end
  end

  def install
    # 圧縮していない 1 つのバイナリを落とすので、落としたファイル名のまま入っている
    bin.install Dir["pix68kcli-*"].first => "pix68kcli"
  end

  test do
    assert_match "pix68kcli v#{version}", shell_output("#{bin}/pix68kcli version")
  end
end
