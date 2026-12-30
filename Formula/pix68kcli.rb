class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.15"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.15/pix68kcli-darwin-arm64"
      sha256 "0fd160fe5b9d6fb8bba38a82478df9cd501e41034486e8b3e90b99e7f9a676ab"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.15/pix68kcli-darwin-amd64"
      sha256 "dafbb28a21fde04f6fc5ebf6c77e273581d85f87c95c7ff8244507b51b761514"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.15/pix68kcli-linux-arm64"
      sha256 "468636fb6c989599f27aa06150984154dbd6bf03f68397548ec5b3bdc331945f"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.15/pix68kcli-linux-amd64"
      sha256 "e60429d20279d8e12dc945e278976702d3f4fef4b95a83d5eabc1ab229b01239"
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
