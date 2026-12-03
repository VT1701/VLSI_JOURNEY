// MemReq: constructor with defaults + pass by name, public access, get/put, handle copy
// Expected output:
//   addr = a000, len = 4, rw = 1
//   addr = a000, len = 4, rw = 0
//   len = 16
//   len = 20

// ===================== CLASS =====================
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

  function bit [7:0] get_len();                     // OUT: 8 bits, IN: nothing
    return len;
  endfunction

  function void put_len(input bit [7:0] new_len);   // OUT: nothing, IN: 8 bits
    len = new_len;
  endfunction
endclass


// ===================== TESTBENCH =====================
module tb;
  initial begin                     // lowercase "initial"
    MemReq m, u;                    // both handles declared at the top. Both null.

    // ---- Step 5: null crash (run once with // removed, then put it back) ----
    // m.display();

    // ---- Step 6: constructor style. THIS line builds the object ----
    m = new(.a(4), .b(32'hA000), .c(1));   // ARGUMENT names a, b, c
    m.display();                           // line 1

    // ---- Step 7: public style ----
    m.rw = 0;                              // variable -> =
    m.display();                           // line 2

    // ---- Step 8: get/put style ----
    m.put_len(16);                         // value goes INSIDE the brackets
    $display("len = %0d", m.get_len());    // read back with GET -> line 3

    // ---- Step 9: handle copy ----
    u = m;                                 // copy the ARROW: u and m share one object
    u.len = 20;                            // change it through u
    $display("len = %0d", m.get_len());    // read through m -> line 4 shows 20: same object!
  end
endmodule
