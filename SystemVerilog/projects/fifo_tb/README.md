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
| 2 | `FifoTxn` transaction class | Done |
| 3 | Driver class | |
| 4 | Reference model (a queue) + checker | |
| 5 | Directed tests: simultaneous read/write (done), fill to full + order (done), read when empty, wrap-around, reset | In progress |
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

## Directed test: simultaneous read and write

**File:** `test_simultaneous_rw.sv` (run with `fifo_if.sv` and `module_FIFO.v`).

**What it shows:** with one value (7) inside, the test raises `wr_en` and `rd_en` at the
same edge, with `data_in` = 9. A FIFO should read out the oldest value and store the new one.

| | `data_out` | `empty` |
|---|---|---|
| Expected | 7 | 0 |
| Actual | x | 0 |

## Directed test: fill to full, then read back

**File:** `test_fill_full.sv` (run with `fifo_if.sv` and `module_FIFO.v`).

**What it shows:** 8 writes (values 1 to 8) fill the FIFO; a 9th write (F) is attempted while
full; then all 8 values are read back.

**Key idea:** checking the `full` flag alone isn't enough. Reading everything back proves the
9th write was really refused (F never appears) and that data leaves in the order it arrived.
The read loop prints 1 time unit after each clock edge (`#1`), because the FIFO updates
`data_out` with `<=` at the edge, and a print at the exact edge would show the old value.

**Expected output** (matches the run)
```
full = 1
full = 1
data_out = 1
data_out = 2
data_out = 3
data_out = 4
data_out = 5
data_out = 6
data_out = 7
data_out = 8
empty = 1
```

## Step 2: FifoTxn transaction class

**File:** `fifo_txn.sv` (runs on its own).

**What it shows:** a class with random `wr_en`, `rd_en` and 4-bit `data`, describing one clock
edge of stimulus, and a loop that randomizes it 10 times.

**Key idea:** `dist` skews `wr_en` to 1 about 70% of the time, so random tests write more
than they read and can reach full. `rd_en` has no constraint, so it stays about 50/50: only
a rule creates a skew.

**Expected output:** 10 lines; write enable = 1 on roughly 7 of them, read enable roughly
half and half, data any value from 0 to 15 (exact values depend on the seed).

## Design finding

**When `wr_en` and `rd_en` are both high at the same edge, the FIFO writes but drops the read.**

**Cause:** in `module_FIFO.v` the write and read are one `if / else if` chain, so once the
write branch is taken, the read branch is never checked. `data_out` stays `x` because no read
ever happened, and the FIFO ends up holding two values instead of one (so `empty` = 0
matches the expected value only by coincidence).

**Fix:** keep the reset `if`, then check write and read as two independent `if` statements,
so both can happen at the same edge. A further refinement is to allow a write while full
when a read frees a slot at the same edge.

**Also noted:** `data_out` is not reset, so it reads `x` until the first read.
