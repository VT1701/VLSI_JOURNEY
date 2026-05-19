module tb_axi4lite_slave;

  reg ACLK;
  reg ARESETn;
  reg  [3:0]  AWADDR;
  reg         AWVALID;
  wire        AWREADY;
  reg  [31:0] WDATA;
  reg         WVALID;
  wire        WREADY;
  wire [1:0]  BRESP;
  wire        BVALID;
  reg         BREADY;
  reg  [3:0]  ARADDR;
  reg         ARVALID;
  wire        ARREADY;
  wire [31:0] RDATA;
  wire [1:0]  RRESP;
  wire        RVALID;
  reg         RREADY;
  
  axi4lite_slave dut (
    .ACLK(ACLK), .ARESETn(ARESETn),
    .AWADDR(AWADDR), .AWVALID(AWVALID), .AWREADY(AWREADY),
    .WDATA(WDATA), .WVALID(WVALID), .WREADY(WREADY),
    .BRESP(BRESP), .BVALID(BVALID), .BREADY(BREADY),
    .ARADDR(ARADDR), .ARVALID(ARVALID), .ARREADY(ARREADY),
    .RDATA(RDATA), .RRESP(RRESP), .RVALID(RVALID), .RREADY(RREADY)
  );
  
  // Clock
  initial ACLK = 0;
  always #5 ACLK = ~ACLK;
  
  // Monitor
  initial begin
    $monitor("T=%0t | wstate=%b rstate=%b | AWVR=%b%b WVR=%b%b BVR=%b%b | ARVR=%b%b RVR=%b%b RDATA=%h",
             $time, dut.write_state, dut.read_state,
             AWVALID, AWREADY, WVALID, WREADY, BVALID, BREADY,
             ARVALID, ARREADY, RVALID, RREADY, RDATA);
  end
  
 initial begin
    ARESETn = 0;
    AWADDR=0; AWVALID=0; WDATA=0; WVALID=0; BREADY=0; ARADDR=0; ARVALID=0; RREADY=0;
    
    #20 ARESETn = 1;
    
    // STEP 2: WRITE 0xDEAD_1234 to 0x4
    #15;  // Wait to T=35
    AWADDR = 4'h4;  AWVALID = 1;
    #10;  // Wait to T=45
    AWVALID = 0;
    
    WDATA = 32'hDEAD_1234;  WVALID = 1;
    #10;  // Wait to T=55 (W handshake fires here)
    WVALID = 0;
    
    BREADY = 1;
    #10;  // T=65
    #10;  // T=75
    BREADY = 0;
    
    // STEP 3: READ from 0x4
    #10;  // T=85
    ARADDR = 4'h4;  ARVALID = 1;
    #10;  // T=95 (AR handshake)
    ARVALID = 0;
    
    RREADY = 1;
    #10;  // T=105 (R handshake — RDATA should show 0xDEAD_1234 here!)
    RREADY = 0;
    
    #50 $finish;
end
endmodule