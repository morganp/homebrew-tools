class NcVerilogNavigate < Formula
  desc "Native ncurses Verilog/SystemVerilog hierarchy navigator"
  homepage "https://github.com/morganp/nc-verilog-navigate"
  url "https://github.com/morganp/nc-verilog-navigate/archive/refs/tags/0.0.1.tar.gz"
  sha256 "630ea78882f217e79fe1d8920ea0dddf8af7ee0b27b5d6bded6cc44ea3fa2e12"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "fmt"
  uses_from_macos "ncurses"

  resource "slang" do
    url "https://github.com/MikePopoloski/slang/archive/refs/tags/v10.0.tar.gz"
    sha256 "2032cd8bb1c1218060abcc2bd27c77e98cc1880741a589bf19d41663c563c9d0"
  end

  def install
    slang_prefix = buildpath/"slang-prefix"

    resource("slang").stage do
      system "cmake", "-S", ".", "-B", "build",
             "-DCMAKE_BUILD_TYPE=Release",
             "-DCMAKE_INSTALL_PREFIX=#{slang_prefix}",
             "-DCMAKE_PREFIX_PATH=#{Formula["fmt"].opt_prefix}",
             "-DSLANG_INCLUDE_TESTS=OFF",
             "-DSLANG_USE_MIMALLOC=OFF"
      system "cmake", "--build", "build"
      system "cmake", "--install", "build"
    end

    system "cmake", "-S", ".", "-B", "build",
           "-DCMAKE_BUILD_TYPE=Release",
           "-DCMAKE_PREFIX_PATH=#{slang_prefix};#{Formula["fmt"].opt_prefix}"
    system "cmake", "--build", "build"

    bin.install "build/ncvnav"
  end

  test do
    (testpath/"leaf.sv").write <<~EOS
      module leaf;
      endmodule
    EOS

    (testpath/"child.sv").write <<~EOS
      module child;
        leaf u_leaf0();
      endmodule
    EOS

    (testpath/"top.sv").write <<~EOS
      module chip_top;
        child u_child();
        leaf u_leaf1();
      endmodule
    EOS

    output = shell_output("#{bin}/ncvnav --summary -top chip_top top.sv child.sv leaf.sv")
    assert_match "configuration resolved", output
    assert_match "top: chip_top", output
  end
end
