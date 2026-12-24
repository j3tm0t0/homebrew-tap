class SXWindow < Formula
  desc "Window manager that looks and works like SX-Window on the X68000"
  homepage "https://github.com/j3tm0t0/s-x-window"
  url "https://github.com/j3tm0t0/s-x-window/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "63e46ef9b7aa7058a026f70d861651f6a3e3edc7a1383a6a7ad786062ce6e0ca"
  license "MIT"
  head "https://github.com/j3tm0t0/s-x-window.git", branch: "main"

  depends_on "pkgconf" => :build
  depends_on "python@3.13" => :build
  depends_on "libx11"
  depends_on "libxext"
  depends_on "libxrandr"
  depends_on "libxres"
  depends_on :linux

  def install
    system "make", "install", "PREFIX=#{prefix}"
    # ログイン画面は Homebrew の PATH を使わない
    inreplace share/"xsessions/s-x-window.desktop", "=s-x-window", "=#{opt_bin}/s-x-window"
  end

  def caveats
    <<~EOS
      To choose S-X-Window on the login screen, run:
        sudo install -Dm644 #{opt_share}/xsessions/s-x-window.desktop /usr/share/xsessions/s-x-window.desktop
      Do this only on a computer that you alone use: anyone who can change files in
      Homebrew could then run code as whoever chooses this session. On a shared
      computer, install the deb package instead.

      After an upgrade, log out and log in again.
    EOS
  end

  test do
    assert_match "s-x-window", shell_output("#{bin}/s-x-window -version")
  end
end
