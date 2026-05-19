# VLSI_JOURNEY

My RTL design and verification portfolio — built as part of a 51-day intensive program targeting semiconductor industry roles.

**Tools:** Verilog / SystemVerilog, Icarus Verilog, EDAPlayground, Vivado, Cmod A7 (Artix-7 FPGA)

---

## Day 10 — AXI4-Lite Slave with Verified Read/Write

**Files:**
- `AXI-4_SLAVE.v` — AXI4-Lite slave with 4 internal 32-bit registers
- `testbench_AXI-4_slave.v` — testbench writing `0xDEAD_1234` to address `0x4`, reading back to verify

### Architecture
- **5 AXI channels:** AW (Write Address), W (Write Data), B (Write Response), AR (Read Address), R (Read Data)
- **Write FSM (4 states):** `IDLE → WAIT_DATA → WRITE_DATA → WRITE_SUCCESS → IDLE`
- **Read FSM (2 states):** `R_IDLE → R_READ → R_IDLE`
- **VALID/READY handshake** on every channel — sender drives VALID, receiver drives READY
- **Address decoding** via `awaddr_reg[3:2]` to select one of 4 registers
- **Active-low asynchronous reset** (`ARESETn`)

### Simulation result
Verified on Icarus Verilog 12.0 via EDAPlayground.
At T=85 of simulation: `RDATA = 0xDEAD_1234` confirms full write→read round-trip works.

### Key learning
The testbench originally used `@(posedge ACLK)` followed by signal assignments. This created a race condition with the design's sampling logic — the FSM transitioned but the register write didn't commit. Fixed by using explicit `#10` time delays, ensuring stimulus signals are stable well before sampling edges. Classic Verilog testbench gotcha worth remembering.

---

## Coming up
- Day 11+: AXI4-Stream, SystemVerilog OOP, AXI Convolution Engine project