# SystemVerilog for Verification

Hands-on SystemVerilog verification work, following *SystemVerilog for Verification*
(Spear & Tumbush, 3rd ed.) and building toward a layered, class-based testbench.

Each file is self-contained, lists its expected output at the top, and runs on
[EDA Playground](https://www.edaplayground.com) (tested with Aldec Riviera-PRO).

## Folders

| Folder | Topic |
|---|---|
| `ch05_oop/` | Classes, handles vs objects, constructors with defaults, pass-by-name, get/put methods, handle copying |
| `projects/` | (coming) Layered ALU testbench: transaction, generator, driver, monitor, scoreboard |

## Daily log

| Date | Work |
|---|---|
| 2026-12-03 | `ch05_oop/`: BusTxn and MemReq classes. Constructor defaults, pass-by-name, public vs get/put access, and `u = m` handle copy (two handles, one object) |
