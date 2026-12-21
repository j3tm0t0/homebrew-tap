class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.11"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.11/pix68kcli-darwin-arm64"
      sha256 "a20b466ca8aa71d50be5a18e4b32917d23509af017720d88007f5350e0c4b130"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.11/pix68kcli-darwin-amd64"
      sha256 "148826dc2dca90e03e94d421d9b880f13e8a7183c819f8c9eaddb285d3176756"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.11/pix68kcli-linux-arm64"
      sha256 "6658f195fe3a9738cf969dd8bf41f3e7797c3cbc0ff882715f0cd286f3cbe773"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.11/pix68kcli-linux-amd64"
      sha256 "368ff24d7eaf3ff7938d56aa77095d642cdb89984c5c7e4130d368ad244d63d8"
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
