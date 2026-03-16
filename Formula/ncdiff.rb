class Ncdiff < Formula
  desc "Metadata-first terminal diff explorer for two directory trees"
  homepage "https://github.com/morganp/ncdiff"
  url "https://github.com/morganp/ncdiff/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "589cac85c07cc953f27603cda78b532077356fcb886db7defddaba8f07876c62"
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
