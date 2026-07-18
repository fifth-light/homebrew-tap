class Mcrcon < Formula
  desc "Console based Minecraft rcon client"
  homepage "https://github.com/Tiiffi/mcrcon"
  url "https://github.com/Tiiffi/mcrcon/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "1743b25a2d031b774e805f4011cb7d92010cb866e3b892f5dfc5b42080973270"
  license "Zlib"

  def install
    system "make"
    bin.install "mcrcon"
    man1.install "mcrcon.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcrcon -v")
  end
end
