class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.17"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.17/pix68kcli-darwin-arm64"
      sha256 "fa26556dafcf663022222d9274f0cbad1e92ba29fa82ccc84e78a6f7c3c05e75"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.17/pix68kcli-darwin-amd64"
      sha256 "cace1a4235e9bc48dab8611ce62b7cf625606e97e97bba8e76d64e5a1c0f804d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.17/pix68kcli-linux-arm64"
      sha256 "c333c807225b132eec5d0a0aa216a242520a909dd72beebde58ad49dd002babe"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.17/pix68kcli-linux-amd64"
      sha256 "20bd49525df3162d3237532c2b618dc71bd9bd07a61edb40f95124a7a334111c"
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
