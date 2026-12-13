# FIFO testbench

Verifying the 8-entry x 4-bit synchronous FIFO in [`module_FIFO.v`](../../../module_FIFO.v),
built up one step at a time alongside the book chapters.

## The design under test

- 8 slots of 4 bits each, with a write pointer and a read pointer.
- On a clock edge, `wr_en` (when not full) stores `data_in` in the slot the write pointer
  points at, then moves the pointer on. `rd_en` (when not empty) puts the slot the read
  pointer points at on `data_out`, then moves that pointer on.
- The pointers are 4 bits: the low 3 bits pick one of 8 slots, and the top bit counts laps.
  Same slot and same lap means **empty**; same slot with the writer one lap ahead means **full**.

## Roadmap

| Step | What | Status |
|---|---|---|
| 0 | Read the RTL and describe it in words | Done |
| 1 | `fifo_if` interface + top module + sanity test | Done |
| 2 | `FifoTxn` transaction class | |
| 3 | Driver class | |
| 4 | Reference model (a queue) + checker | |
| 5 | Directed tests: fill to full, drain to empty, reset | |
| 6 | Constrained-random tests | |
| 7 | Functional coverage | |

## Step 1: interface and top module

**Files:** `fifo_if.sv`, `top.sv` (run together with `module_FIFO.v`).

**What it shows:** the FIFO's 8 signals bundled into one interface, `fifo_if`, with a `TB`
modport for the testbench's view (it drives `rst`, `wr_en`, `rd_en`, `data_in` and watches
`data_out`, `full`, `empty`). The top module makes the clock, builds one interface instance
`bus`, connects the FIFO's ports to it, and runs a short directed test.

**Key idea:** signals declared inside an interface are reached through the instance name
(`bus.wr_en`). Later, the testbench classes will get one handle to this bundle instead of
eight separate wires, since a class cannot have ports.

**Expected output**
```
data_out = 7
```
