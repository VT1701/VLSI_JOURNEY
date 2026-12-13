// Chapter 5 exercises 1-4: MemTrans class, constructor with defaults,
// pass by name, changing a field, and deallocating an object.

class MemTrans;
  logic [7:0] data_in;
  logic [3:0] address;

  // Constructor with arguments; each defaults to 0
  function new(input logic [7:0] a = 0, input logic [3:0] b = 0);
    data_in = a;
    address = b;
  endfunction

  function void print();
    $display("Data_in = %0d, address = %0d", data_in, address);
  endfunction
endclass

module tb;
  MemTrans t, u;              // two handles, both null at first

  initial begin
    t = new(.b(2));           // Obj1: data_in = 0 (default), address = 2
    u = new(.a(3), .b(4));    // Obj2: data_in = 3, address = 4
    t.print();
    u.print();

    t.address = 4'hF;         // change a field of an existing object (no new())
    t.print();
    u.print();

    u = null;                 // no handle points to Obj2 any more: it is freed
  end
endmodule
