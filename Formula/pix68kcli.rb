class Pix68kcli < Formula
  desc "CLI for the HTTP API of pix68k, an X68000 emulator for Raspberry Pi"
  homepage "https://github.com/j3tm0t0/pix68k"
  version "0.2.8"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.8/pix68kcli-darwin-arm64"
      sha256 "fd71e98416af6fe63d3c37250f326174f06099d34448f47740e76edd5e390c60"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.8/pix68kcli-darwin-amd64"
      sha256 "956c1a50ab9d856ba308d0dc34f20450ef425c947c920a591319455aa5ee3088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.8/pix68kcli-linux-arm64"
      sha256 "ce520fe5e4ac90ee9cc10a11ab437eb7e3639d448dde01c3f94d5905d8551b82"
    end
    on_intel do
      url "https://github.com/j3tm0t0/pix68k/releases/download/v0.2.8/pix68kcli-linux-amd64"
      sha256 "db055aa9dce74f05d11beabe8c71633e5ffa2324cd742cccf8448b24a06b4b7e"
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
