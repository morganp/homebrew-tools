class Ncdiff < Formula
  desc "Metadata-first terminal diff explorer for two directory trees"
  homepage "https://github.com/morganp/ncdiff"
  url "https://github.com/morganp/ncdiff/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "f4a3d95ff763cfa786bc2a286f8bc01d2a1ea8f79e09c488ff029d85783c6f13"
  license "MIT"

  uses_from_macos "ncurses"

  def install
    system "make", "CC=#{ENV.cc}", "CFLAGS=#{ENV.cflags} -std=c11", "LDFLAGS=-lncurses"
    bin.install "ncdiff"
  end

  test do
    assert_predicate bin/"ncdiff", :exist?
  end
end
