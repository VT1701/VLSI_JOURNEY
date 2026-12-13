// Chapter 5 exercise 7: MemTrans contains a PrintUtilities object
// and uses it to print its own fields.

class PrintUtilities;

  function void print_4(input string name,
                        input [3:0] val_4bits);
    $display("%t: %s = %h", $time, name, val_4bits);
  endfunction

  function void print_8(input string name,
                        input [7:0] val_8bits);
    $display("%t: %s = %h", $time, name, val_8bits);
  endfunction

endclass


class MemTrans;
  bit [7:0] data_in;
  bit [3:0] address;
  PrintUtilities print;                  // handle to the inner helper object

  function new();
    print = new();                       // build the inner object
  endfunction

  function void print_all;
    print.print_4("address", address);   // 4-bit field -> print_4
    print.print_8("data_in", data_in);   // 8-bit field -> print_8
  endfunction

endclass


module tb;
  MemTrans m;

  initial begin
    m = new();
    m.data_in = 8'h10;
    m.address = 4'hA;
    m.print_all();
  end
endmodule
