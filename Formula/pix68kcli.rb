class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.14"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.14/pix68kcli-darwin-arm64"
      sha256 "6cf03cdc4d85628d620e612098047f9772663c16f7d18f45606d84b42e058777"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.14/pix68kcli-darwin-amd64"
      sha256 "4f84d35b2ead20e346cd68d1dbd019d4116a533a1df2d9d1c3c30920e07c74f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.14/pix68kcli-linux-arm64"
      sha256 "9d9eddda11306fe70725df2ed9657c4f648844085d259d2ae17727f052e4ee3e"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.14/pix68kcli-linux-amd64"
      sha256 "91c6ae0dc6a12a30dde15edd18f10c0c6749a7daf516df574b3f45c6daf734a3"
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
