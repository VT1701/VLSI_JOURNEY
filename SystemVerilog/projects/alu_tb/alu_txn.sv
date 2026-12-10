// AluTxn: one ALU operation (opcode, a, b) as a transaction object.
// opcode: 0 = ADD, 1 = SUB, 2 = AND, 3 = OR
// Expected output:
//   id = 1, opcode = 0, a = 10, b = 20
//   id = 2, opcode = 1, a = 30, b = 5
//   id = 3, opcode = 0, a = 99, b = 20

class AluTxn;
  bit [1:0] opcode;           // real data
  bit [7:0] a, b;             // real data
  int id;                     // meta-data: unique number per transaction
  static int count;           // shared by all transactions, used to make the ids

  function new();
    count++;
    id = count;
  endfunction

  // Copy: builds a new object (so it gets its own id) and copies the data fields
  function AluTxn copy();
    copy = new();
    copy.a      = a;
    copy.b      = b;
    copy.opcode = opcode;
  endfunction

  function void display();
    $display("id = %0d, opcode = %0d, a = %0d, b = %0d", id, opcode, a, b);
  endfunction
endclass

module tb;
  AluTxn t1, t2, t3;
  initial begin
    t1 = new();
    t1.opcode = 0;
    t1.a = 10;
    t1.b = 20;
    t2 = new();
    t2.opcode = 1;
    t2.a = 30;
    t2.b = 5;
    t3 = t1.copy();           // separate object with t1's data and a new id
    t3.a = 99;                // changes only the copy
    t1.display();
    t2.display();
    t3.display();
  end
endmodule
