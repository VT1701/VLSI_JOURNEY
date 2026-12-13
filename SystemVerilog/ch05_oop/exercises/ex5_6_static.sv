// Chapter 5 exercises 5-6: a static variable and a static method.

class MemTrans;
  logic [7:0] data_in;
  logic [3:0] address;
  static logic [3:0] last_address;      // one copy shared by the whole class

  function new(input logic [7:0] a = 0, input logic [3:0] b = 0);
    data_in      = a;
    address      = b;
    last_address = address;              // one-time copy, only when new() runs
  endfunction

  function void print();
    $display("Data_in = %0d, address = %0d", data_in, address);
  endfunction

  // A static method has no object, so it can only use static members
  static function void print_last_address();
    $display("last_address = %0d", last_address);
  endfunction
endclass

module tb;
  MemTrans t, u;

  initial begin
    t = new(.b(2));
    u = new(.a(3), .b(4));
    $display("last_address = %0d", MemTrans::last_address);
    t.address = 4'hF;                    // plain assignment: constructor does not run
    MemTrans::print_last_address();      // called through the class, no handle
  end
endmodule
