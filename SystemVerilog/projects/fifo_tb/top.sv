// Top module: makes the clock, builds the interface, connects the FIFO,
// and runs a first sanity test (reset, write one value, read it back).
//
// Expected output:
//   data_out = 7

module top;
  bit clk;
  fifo_if bus(clk);                 // one bundle of FIFO signals

  initial clk = 0;
  always #5 clk = ~clk;             // clock period 10

  initial begin
    bus.rst   = 1;                  // hold reset at time 0
    bus.wr_en = 0;
    bus.rd_en = 0;
    @(posedge clk); bus.rst = 0;

    bus.data_in = 4'h7; bus.wr_en = 1;      // write 7
    @(posedge clk); bus.wr_en = 0; bus.rd_en = 1;   // read it back
    @(posedge clk); bus.rd_en = 0;
    @(posedge clk); $display("data_out = %0d", bus.data_out);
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
