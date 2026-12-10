class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.10"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.10/pix68kcli-darwin-arm64"
      sha256 "d03c678aa47848609c9236060fe11bac8e7f9d7fa03ccd16b231cbcd792ceecb"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.10/pix68kcli-darwin-amd64"
      sha256 "924590b0be5a1df579ca9ea6f1c25f034c8a6eae83dc87893b57dd53172a07aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.10/pix68kcli-linux-arm64"
      sha256 "e43091cd41ec03d680b0c2b68cf4f678db8f4602a1d5db41059af0166060dab8"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.10/pix68kcli-linux-amd64"
      sha256 "591798b3000d45ef080a1c5f431a6ff47ea6d174a47150419c48e659b3d0edcd"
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
