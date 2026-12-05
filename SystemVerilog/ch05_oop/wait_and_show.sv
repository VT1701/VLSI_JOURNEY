// wait_and_show: a task inside a class can wait; a function can't.
// Expected output:
//   before : 0
//   addr = 0, len = 0, rw = 0
//   after : 10

class MemReq;
  bit [7:0]  len;
  bit [31:0] addr;
  bit        rw;

  function new(input bit [7:0] a = 0, input bit [31:0] b = 0, input bit c = 0);
    len  = a;
    addr = b;
    rw   = c;
  endfunction

  function void display();
    $display("addr = %0h, len = %0d, rw = %0d", addr, len, rw);
  endfunction

  // A task can consume time: wait 10 units, then display.
  // Inside the class, display() is called directly, without a handle.
  task wait_and_show();
    #10;
    display();
  endtask
endclass

module tb;
  MemReq m;

  initial begin
    m = new();
    $display("before : %0t", $time);
    m.wait_and_show();              // outside the class, call through the handle
    $display("after : %0t", $time);
  end
endmodule
