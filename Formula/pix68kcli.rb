class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.12"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.12/pix68kcli-darwin-arm64"
      sha256 "cdbecb9068f11164d510e4f9bfe53ec6b4c981428ef9120e1db27082f01a6445"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.12/pix68kcli-darwin-amd64"
      sha256 "8a63e098b4d6638cff6f494a964cb269920f11a01f29cac782162e7403ca5ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.12/pix68kcli-linux-arm64"
      sha256 "6f8f604fb02bd57b03e1b94df57c65738c8db9ef32a4a2276b79a4ad9dbbe0a1"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.12/pix68kcli-linux-amd64"
      sha256 "de03ae634307134e4fddc682e0787b31722230b0ce0681be17f63c1e2ca00042"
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
