class Sss < Formula
  desc "Keep MFA STS session tokens fresh in ~/.aws/credentials"
  homepage "https://github.com/j3tm0t0/sss"
  url "https://github.com/j3tm0t0/sss/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3d63068ad063d84cc18c24260f15eacb65117b8731589c5a3f16ae9092a0c872"
  license "Apache-2.0"
  head "https://github.com/j3tm0t0/sss.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "usage: sss", shell_output("#{bin}/sss help")
  end
end
