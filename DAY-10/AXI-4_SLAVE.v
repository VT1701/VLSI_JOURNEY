module axi4lite_slave (
  input  wire        ACLK,
  input  wire        ARESETn,
  
  // AW channel
  input  wire [3:0]  AWADDR,
  input  wire        AWVALID,
  output reg         AWREADY,
  
  // W channel
  input  wire [31:0] WDATA,
  input  wire        WVALID,
  output reg         WREADY,
  
  // B channel
  output reg  [1:0]  BRESP,
  output reg         BVALID,
  input  wire        BREADY,
  
  // AR channel
  input  wire [3:0]  ARADDR,
  input  wire        ARVALID,
  output reg         ARREADY,
  
  // R channel
  output reg  [31:0] RDATA,
  output reg  [1:0]  RRESP,
  output reg         RVALID,
  input  wire        RREADY
);

  // Internal storage
  reg [31:0] registers [0:3];
  reg [3:0]  awaddr_reg;
  reg [3:0]  araddr_reg;
  
  // Write FSM states
  parameter IDLE          = 2'd0,
            WAIT_DATA     = 2'd1,
            WRITE_DATA    = 2'd2,
            WRITE_SUCCESS = 2'd3;
  reg [1:0] write_state, write_next;
  
  // Read FSM states  
  parameter R_IDLE = 1'b0,
            R_READ = 1'b1;
  reg read_state, read_next;
  
  // ===== WRITE FSM =====
  
  // Block 1: state register
  always @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn)
      write_state <= IDLE;
    else
      write_state <= write_next;
  end
  
  // Block 2: next state logic
  always @(*) begin
    write_next = write_state;
    case (write_state)
      IDLE:          if (AWVALID && AWREADY) write_next = WAIT_DATA;
      WAIT_DATA:     if (WVALID && WREADY)   write_next = WRITE_DATA;
      WRITE_DATA:                            write_next = WRITE_SUCCESS;
      WRITE_SUCCESS: if (BVALID && BREADY)   write_next = IDLE;
    endcase
  end
  
  // Block 3a: write output logic
  always @(*) begin
    AWREADY = 1'b0;
    WREADY  = 1'b0;
    BVALID  = 1'b0;
    BRESP   = 2'b00;
    
    case (write_state)
      IDLE:          AWREADY = 1'b1;
      WAIT_DATA:     WREADY  = 1'b1;
      WRITE_DATA:    ; // nothing
      WRITE_SUCCESS: BVALID  = 1'b1;
    endcase
  end
  
  // Block 3b: address capture + register write
  always @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn) begin
      awaddr_reg   <= 4'h0;
      registers[0] <= 32'h0;
      registers[1] <= 32'h0;
      registers[2] <= 32'h0;
      registers[3] <= 32'h0;
    end
    else begin
      if (AWVALID && AWREADY) awaddr_reg <= AWADDR;
      if (WVALID && WREADY)   registers[awaddr_reg[3:2]] <= WDATA;
    end
  end
  
  // ===== READ FSM =====
  
  // Block 1: state register
  always @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn)
      read_state <= R_IDLE;
    else
      read_state <= read_next;
  end
  
  // Block 2: next state logic
  always @(*) begin
    read_next = read_state;
    case (read_state)
      R_IDLE: if (ARVALID && ARREADY) read_next = R_READ;
      R_READ: if (RVALID && RREADY)   read_next = R_IDLE;
    endcase
  end
  
  // Block 3a: read output logic
  always @(*) begin
    ARREADY = 1'b0;
    RVALID  = 1'b0;
    RDATA   = 32'h0;
    RRESP   = 2'b00;
    
    case (read_state)
      R_IDLE: ARREADY = 1'b1;
      R_READ: begin
        RVALID = 1'b1;
        RDATA  = registers[araddr_reg[3:2]];
      end
    endcase
  end
  
  // Read address capture
  always @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn)
      araddr_reg <= 4'h0;
    else if (ARVALID && ARREADY)
      araddr_reg <= ARADDR;
  end
  
endmodule