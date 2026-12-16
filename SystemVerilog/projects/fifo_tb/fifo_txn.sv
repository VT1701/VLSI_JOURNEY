// Step 2: FifoTxn transaction class.
// One object describes what the testbench does on one clock edge:
// write or not, read or not, and the data to write.
//
// Run on its own (no FIFO needed). Prints 10 random transactions.
// Expected: write enable = 1 on about 7 of 10 lines (dist 70/30);
// read enable about half and half (no constraint); data any value 0-15.

class FifoTxn;
  rand bit       wr_en;
  rand bit       rd_en;
  rand bit [3:0] data;

  // Write more often than not, so random tests can reach full
  constraint c_write_more { wr_en dist {1 := 70, 0 := 30}; }

  function void display();
    $display("write enable = %0d, read enable = %0d, data = %0d", wr_en, rd_en, data);
  endfunction
endclass

module top;
  FifoTxn f;

  initial begin
    f = new();
    repeat (10) begin
      if (!f.randomize()) $finish;
      f.display();
    end
    $finish;
  end
endmodule
