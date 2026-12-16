# SystemVerilog for Verification

Hands-on SystemVerilog verification work, following *SystemVerilog for Verification*
(Spear & Tumbush, 3rd ed.) and building toward a layered, class-based testbench.

Each file is self-contained, lists its expected output at the top, and runs on
[EDA Playground](https://www.edaplayground.com) (tested with Aldec Riviera-PRO).

## Folders

| Folder | Topic |
|---|---|
| `ch05_oop/` | Classes, handles vs objects, constructors with defaults, pass-by-name, get/put methods, handle copying |
| `projects/alu_tb/` | Layered ALU testbench, built one layer per chapter ([roadmap](projects/alu_tb/README.md)) |
| `projects/fifo_tb/` | Testbench for the synchronous FIFO in `module_FIFO.v`, built step by step ([roadmap](projects/fifo_tb/README.md)) |

## How I work

For every section I study:
1. Write the code from memory and run it.
2. Fix it until the output matches what I predicted.
3. Explain what the code does and the key idea in that chapter's README.
4. Commit, and add one line to the log below.

## Daily log

| Date | Work |
|---|---|
| 2026-12-03 | `ch05_oop/`: BusTxn and MemReq classes. Constructor defaults, pass-by-name, public vs get/put access, and `u = m` handle copy (two handles, one object) |
| 2026-12-05 | `ch05_oop/wait_and_show.sv`: task inside a class that waits `#10` then displays; before/after times show a task can consume time |
| 2026-12-10 | `projects/alu_tb/alu_txn.sv`: ALU transaction class with unique ids (static counter) and `copy()`; first step of the layered testbench |
| 2026-12-13 | `ch05_oop/exercises/`: all 9 Chapter 5 exercises: constructor arguments and pass by name, `null`, static variable and method, inner helper object, array of handles filled by a `ref` task with `foreach`, deep copy |
| 2026-12-13 | `projects/fifo_tb/`: FIFO testbench step 1: `fifo_if` interface with a TB modport, top module with clock and DUT connections, and a reset/write/read sanity test |
| 2026-12-13 | `projects/fifo_tb/test_simultaneous_rw.sv`: directed test for read and write at the same edge; found that the FIFO drops the read (if/else-if chain in the RTL) |
| 2026-12-15 | `projects/fifo_tb/test_fill_full.sv`: fill-to-full test: full flag, 9th write refused, all 8 values read back in order, empty at the end |
| 2026-12-16 | `projects/fifo_tb/fifo_txn.sv`: FIFO testbench step 2: `FifoTxn` class with random enables and data, `dist` to write more often than read |
