// BusTxn: class with get/put for a 4-bit id, public vs get/put style
// Expected output:
//   addr = 1000, id = 3
//   id = 9

// ===================== THE CLASS (blueprint) =====================
class BusTxn;
  bit [3:0]  id;     // properties: plain variables (bit), NOT input
  bit [15:0] addr;

  // Constructor: runs on new(). "= 0" defaults let you call new() with no arguments
  function new(input bit [3:0] a = 0, input bit [15:0] b = 0);
    id   = a;        // LEFT side receives: property = argument
    addr = b;
  endfunction

  // Prints both properties
  function void display();
    $display("addr = %0h, id = %0d", addr, id);
  endfunction

  // GET: gives back id. Return type matches id (4 bits). Takes no input.
  function bit [3:0] get_id();
    return id;
  endfunction

  // PUT: takes a 4-bit value in and stores it. Gives nothing back -> void
  function void put_id(input bit [3:0] new_id);
    id = new_id;
  endfunction
endclass


// ===================== THE TESTBENCH =====================
module tb;
  initial begin
    BusTxn t;            // declare a handle: ClassName handleName. t = null

    // ---- STEP 5: null crash ----
    // Remove the // below and run once to see the run-time error, then put it back.
    // t.display();

    // ---- STEP 6: public style ----
    t = new();           // build an object (id = 0, addr = 0), point t at it
    t.id   = 3;          // variable -> use =
    t.addr = 16'h1000;
    t.display();         // method -> use ( )

    // ---- STEP 7: get/put style ----
    t.put_id(9);                          // method call through the dot
    $display("id = %0d", t.get_id());     // get returns a value, so it can go inside $display
  end
endmodule
