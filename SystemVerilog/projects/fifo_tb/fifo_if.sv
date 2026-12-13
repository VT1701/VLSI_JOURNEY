// Interface for the 8-entry x 4-bit synchronous FIFO (module_FIFO.v at the repo root).
// Bundles the FIFO's signals so the testbench, and later its classes,
// reach all of them through one handle.

interface fifo_if (input bit clk);
  logic       rst, wr_en, rd_en;
  logic [3:0] data_in, data_out;
  logic       full, empty;

  // Testbench view: it drives the controls and data_in, and watches the outputs
  modport TB (output rst, wr_en, rd_en, data_in,
              input  data_out, full, empty, clk);
endinterface
