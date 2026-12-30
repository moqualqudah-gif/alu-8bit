# 8-bit ALU

A small combinational ALU in SystemVerilog with eight operations.

This was a warm-up assignment for ESE 507 at Stony Brook University. The course gave us an ALU with the first five operations and a short testbench. I added the last three operations and extended the tests to cover all eight.

| `op` | Operation | |
| --- | --- | --- |
| 0 | `in0 + in1` | given |
| 1 | `in0 - in1` | given |
| 2 | `in0 & in1` | given |
| 3 | `in0 \| in1` | given |
| 4 | `in0 ^ in1` | given |
| 5 | `-in1` | added |
| 6 | `in0 * in1`, low 8 bits | added |
| 7 | `~in0` | added |

## Testing

The testbench runs 27 cases, including overflow, and each one has its expected result in a comment. I checked them in QuestaSim.

![Simulation waveform](docs/waveform.png)

## Synthesis

In Synopsys Design Compiler with the Nangate 45 nm library:

- **Area:** 260.68 µm²
- **Longest path:** 1.05 ns

## Files

- `comb_alu.sv`: the ALU
- `comb_alu_tb.sv`: the testbench
