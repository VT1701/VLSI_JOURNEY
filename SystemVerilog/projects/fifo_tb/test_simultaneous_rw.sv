// Directed test: write and read at the same clock edge.
// Run together with fifo_if.sv and module_FIFO.v (this file replaces top.sv).
//
// The FIFO holds one value (7). At one edge, wr_en and rd_en are both high,
// with data_in = 9. A correct FIFO reads out the oldest value and stores 9.
//
// Expected (correct FIFO): data_out = 7, empty = 0
// Actual (this RTL):       data_out = x, empty = 0   -> the read is dropped

module top;
  bit clk;
  fifo_if bus(clk);

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    bus.rst   = 1;
    bus.wr_en = 0;
    bus.rd_en = 0;
    @(posedge clk); bus.rst = 0;

    bus.data_in = 4'h7; bus.wr_en = 1;                    // write 7
    @(posedge clk); bus.data_in = 4'h9; bus.wr_en = 1; bus.rd_en = 1;  // write 9 and read, same edge
    @(posedge clk); bus.wr_en = 0; bus.rd_en = 0;

    @(posedge clk); $display("data_out = %0d, empty = %0d", bus.data_out, bus.empty);
    $finish;
  end

  FIFO dut(.clk(clk),
           .rst(bus.rst),
           .wr_en(bus.wr_en),
           .rd_en(bus.rd_en),
           .data_in(bus.data_in),
           .data_out(bus.data_out),
           .full(bus.full),
           .empty(bus.empty));
endmodule
