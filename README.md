# Synchronous FIFO in Verilog

A parameterized Synchronous FIFO designed in Verilog HDL.

## Specifications
- Depth: 8
- Width: 8-bit
- Type: Synchronous (single clock)
- Flags: Full and Empty using extra-bit pointer logic

## Files
- `sync_fifo.v` - FIFO design
- `tb_sync_fifo.v` - Self-checking testbench

## Verification
The testbench verifies:
- Writing data 1 to 8
- Full flag assertion after 8 writes
- Overflow protection (writing 99 when full is blocked)
- Reading data back in the same order (1 to 8)
- Empty flag assertion after reading all data

## Result
TEST PASSED

## Tools Used
- Verilog HDL
- EDA Playground (Icarus Verilog)
- EPWave for waveform analysis
