# Asynchronous FIFO in Verilog

A 16 × 8-bit FIFO transfers bytes between a 100 MHz writer and a 50 MHz reader. The design uses eight custom Verilog modules connected in Vivado IP Integrator. The simulation shows how the FIFO preserves byte order when the writer fills the buffer faster than the reader can drain it.

**Target** — Digilent Zybo Z7-20 · **Toolchain** — Vivado 2019.1 · **Verification** — Behavioral simulation

## Block design

![Vivado block design showing write and read control logic connected to dual-port memory](images/block_diagram.PNG)

Each side maintains a five-bit binary pointer. The lower four bits select one of 16 memory locations. The extra bit distinguishes a full buffer from an empty one when the addresses match.

1. The source clock registers the Gray encoding of the next binary pointer.
2. Two flip-flop stages in the destination clock domain synchronize the Gray pointer.
3. The destination converts the synchronized pointer back to binary and compares it with its local pointer.

The read side asserts `empty` when all five bits match. The write side asserts `full` when the addresses match and the wrap bits differ. Synchronization delays the remote pointer update, so a flag may stay asserted briefly after the other side makes progress.

## Interface

| Signal | Direction | Behavior |
| --- | --- | --- |
| `reset_n` | Input | Active-low reset with asynchronous assertion and synchronized release in each domain |
| `w_clk`, `r_clk` | Input | Write and read clocks |
| `w_en`, `w_data[7:0]` | Input | Write one byte on a rising write edge when enabled and space is available |
| `full` | Output | Blocks writes while asserted |
| `r_en` | Input | Request one byte on a rising read edge |
| `r_data[7:0]` | Output | Registered output updated after an accepted read |
| `empty` | Output | Blocks reads while asserted |

Keep requests low while the local resets release. Sample `r_en && !empty` at the rising read edge to determine whether a read was accepted. On the final read, `empty` can rise as the last byte appears on `r_data`.

## Project files

| Path | Contents |
| --- | --- |
| [rtl/](rtl/) | Memory, pointer controllers, converters, synchronizers, enable logic and HDL wrapper |
| [tcl/ASYNC_FIFO_CDC.tcl](tcl/ASYNC_FIFO_CDC.tcl) | Vivado project export |
| [testbench/tb_fifo.v](testbench/tb_fifo.v) | Simulation top |
| [images/](images/) | Block design and simulation screenshots |

## Run the simulation

1. Open Vivado 2019.1. In the Tcl Console, change to this project's `tcl` directory and run `source ASYNC_FIFO_CDC.tcl`.
2. Check that the project resolves the RTL sources and block design. If the export references the original workstation, update the paths to the local checkout.
3. Set `async_fifo_bd_wrapper` as the design top. Add `testbench/tb_fifo.v` as a simulation source if necessary and select `tb_fifo` as the simulation top.
4. Select **Run Simulation → Run Behavioral Simulation**, then **Run All**. Use hexadecimal radix for both data buses.

## Simulation results

![Vivado waveform showing a complete fill and drain from 0x01 through 0x10](images/simulation.PNG)

The waveform shows a 16-byte fill and drain. The first read occurs at approximately 410 ns. At 425 ns, the write side sees the updated read pointer and clears `full`. The last byte, `0x10`, appears at 710 ns as `empty` asserts.

A separate extended simulation checked **80 bytes**. It verified ordered reads, blocked an extra write and read at the buffer limits, then transferred 64 bytes with concurrent requests and repeated pointer wraparound.

These results cover functional simulation. Hardware timing, Gray-bus skew and operation on the physical board remain unverified.
