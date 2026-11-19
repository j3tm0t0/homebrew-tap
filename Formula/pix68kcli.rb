class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-darwin-arm64"
      sha256 "96778de61795a3e32a221fa9113b5a9eed327fe3a8164ac29fa5fc30f5cc2979"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-darwin-amd64"
      sha256 "0d681e096329e3c3d2771a2403cf43e375bbfd6e53d534b91b750f3bb303f642"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-linux-arm64"
      sha256 "444461675dd2f3216d57458479fefe5955038f2f72f5e366701e56f729093bd6"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.0/pix68kcli-linux-amd64"
      sha256 "4422891dda7ffb377d0af2905f49af0b993c9aea406cb8febd661d89fd1ee7fb"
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
