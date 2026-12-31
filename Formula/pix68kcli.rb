class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.16"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.16/pix68kcli-darwin-arm64"
      sha256 "cf3e6933357d6a440c2f5747508f8c05ffb6cd60d350e6ff1372b54cecbbc541"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.16/pix68kcli-darwin-amd64"
      sha256 "ee379694d71c39159b26c813eb94f90dbcd05e1cdad057bd58447f5292757127"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.16/pix68kcli-linux-arm64"
      sha256 "0e5fa01a265b5213fea45b60c65051cd30283628ad46004c768c01de10b0fd8e"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.16/pix68kcli-linux-amd64"
      sha256 "691c4d125303710cf696b2907a36efeaae79e75ef5fc822ad1a96e337a9be60c"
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
