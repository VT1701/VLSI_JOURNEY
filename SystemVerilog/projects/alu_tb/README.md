# Layered ALU Testbench (in progress)

A class-based SystemVerilog testbench for a small ALU, built one layer per chapter
of *SystemVerilog for Verification*. Each step is a separate commit, so the history
shows the testbench growing.

## Roadmap

| Step | Chapter | What gets added | Status |
|---|---|---|---|
| 1 | Ch 4 | ALU RTL (add, sub, and, or) + interface with clocking block | To do |
| 2 | Ch 5 | `Transaction` class: opcode, a, b, display, copy | Done (`alu_txn.sv`) |
| 3 | Ch 6 | Random transactions with constraints (generator) | To do |
| 4 | Ch 7 | Driver, monitor, scoreboard connected by mailboxes | To do |
| 5 | Ch 8 | Error-injection transactions using inheritance | To do |
| 6 | Ch 9 | Functional coverage: covergroups on opcode and operand corners | To do |
| 7 | UVM | Port the environment to UVM | Later |

## alu_txn.sv: the transaction class

**What it shows:** `AluTxn` holds one ALU operation: a 2-bit `opcode` and two 8-bit operands.
Each object gets a unique `id` from a static counter in the constructor, and `copy()` makes an
independent duplicate.

**Key idea:** `copy()` calls `new()`, so a copy is a separate object with its own `id`.
Changing the copy (`t3.a = 99`) leaves the original (`t1.a = 10`) untouched. The `id` is
meta-data for tracking transactions while debugging; it is not part of the operation itself.

**Expected output**
```
id = 1, opcode = 0, a = 10, b = 20
id = 2, opcode = 1, a = 30, b = 5
id = 3, opcode = 0, a = 99, b = 20
```
