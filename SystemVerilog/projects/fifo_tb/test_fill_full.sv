// Directed test: fill to full, try a 9th write, then read everything back.
// Run together with fifo_if.sv and module_FIFO.v (this file replaces top.sv).
//
// Checks: full = 1 after 8 writes; the 9th write is refused (full stays 1 and
// the value F never comes out); data comes out in the order written; empty = 1 at the end.
//
// Expected output:
//   full = 1
//   full = 1
//   data_out = 1 ... data_out = 8 (one line each)
//   empty = 1

module top;
  bit clk;
  fifo_if bus(clk);

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    // Reset
    bus.rst   = 1;
    bus.wr_en = 0;
    bus.rd_en = 0;
    @(posedge clk); bus.rst = 0;

    // Write 8 values: 1 to 8
    @(posedge clk);
    bus.data_in = 0;
    @(posedge clk);
    repeat (8) begin
      bus.data_in = bus.data_in + 1;
      bus.wr_en = 1;
      @(posedge clk);
    end
    bus.wr_en = 0;
    @(posedge clk);
    $display("full = %0d", bus.full);

    // 9th write while full: should be refused
    @(posedge clk) bus.data_in = 4'hF;
    bus.wr_en = 1;
    @(posedge clk); bus.wr_en = 0;
    @(posedge clk);
    $display("full = %0d", bus.full);

    // Read all 8 back; #1 waits until the FIFO's update at the edge has landed
    @(posedge clk);
    repeat (8) begin
      bus.rd_en = 1;
      @(posedge clk); #1 $display("data_out = %0d", bus.data_out);
    end
    bus.rd_en = 0;
    @(posedge clk);
    $display("empty = %0d", bus.empty);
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
