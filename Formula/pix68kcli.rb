class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.13"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.13/pix68kcli-darwin-arm64"
      sha256 "787ccbf38fbfda0a09f37c07d5d0608c1979bc3b9dda1eb88a632cc3a58cf26d"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.13/pix68kcli-darwin-amd64"
      sha256 "23d0402383b84019e462069d58c80cc04e3708f332107170340f087ccdebc37e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.13/pix68kcli-linux-arm64"
      sha256 "9b7724e2fd2a2aaf669e400ad995921ca080b6b61224af8ef7bdd5c2db04b790"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.13/pix68kcli-linux-amd64"
      sha256 "8c64fc145d725df648b5b47dd86d897f7c4a21297f33901a85399f9432b7e57f"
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
