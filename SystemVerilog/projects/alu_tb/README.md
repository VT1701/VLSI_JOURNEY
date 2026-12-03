# Layered ALU Testbench (in progress)

A class-based SystemVerilog testbench for a small ALU, built one layer per chapter
of *SystemVerilog for Verification*. Each step is a separate commit, so the history
shows the testbench growing.

## Roadmap

| Step | Chapter | What gets added | Status |
|---|---|---|---|
| 1 | Ch 4 | ALU RTL (add, sub, and, or) + interface with clocking block | To do |
| 2 | Ch 5 | `Transaction` class: opcode, a, b, display, copy | To do |
| 3 | Ch 6 | Random transactions with constraints (generator) | To do |
| 4 | Ch 7 | Driver, monitor, scoreboard connected by mailboxes | To do |
| 5 | Ch 8 | Error-injection transactions using inheritance | To do |
| 6 | Ch 9 | Functional coverage: covergroups on opcode and operand corners | To do |
| 7 | UVM | Port the environment to UVM | Later |
