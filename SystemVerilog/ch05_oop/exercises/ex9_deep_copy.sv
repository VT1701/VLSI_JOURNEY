// Chapter 5 exercise 9: deep copy of MemTrans, which contains a
// Statistics object. The book assumes Statistics has its own copy();
// a minimal version is written here so the file compiles.

package automatic my_package;

  class Statistics;
    int count;
    function Statistics copy();
      copy = new();
      copy.count = count;
    endfunction
  endclass

  class MemTrans;
    bit [7:0] data_in;
    bit [3:0] address;
    Statistics stats;

    function new();
      data_in = 3;
      address = 5;
      stats = new();
    endfunction

    // Deep copy: new object, plain fields copied, inner object copied too
    function MemTrans copy();
      copy = new();
      copy.data_in = data_in;
      copy.address = address;
      copy.stats   = stats.copy();       // its own Statistics, not shared
    endfunction
  endclass

endpackage

module tb;
  import my_package::*;
  MemTrans m1, m2;

  initial begin
    m1 = new();
    m2 = m1.copy();
    m2.data_in = 9;
    $display("data_in of m1 = %0d, data_in of m2 = %0d", m1.data_in, m2.data_in);
    if (m1.stats != m2.stats)
      $display("m1 and m2 have separate Statistics objects");
  end
endmodule
