# FPGA-Based 4-Bit Digital Counter with 7-Segment Display

A structural Verilog HDL design of a clock-driven 4-bit counter with synchronous reset and hexadecimal 7-segment display decoding, targeting the Digilent Nexys A7 FPGA board using Xilinx Vivado.

## Features
- Counts from 0 to 15 and rolls over to 0.
- Synchronous reset using the board's center push button.
- Clock divider with a configurable divisor for visible counting.
- Four D flip-flop instances and combinational next-state logic.
- Seven-segment decoding for hexadecimal 0–F on one display digit.
- Self-checking testbench for counting, display patterns, rollover and reset.

## Repository structure
```text
fpga-4bit-counter/
├── README.md
├── src/
│   └── counter.v
├── sim/
│   └── counter_tb.v
├── constraints/
│   └── counter.xdc
├── docs/
│   ├── rtl_schematic.png
│   └── simulation_waveform.png
└── .gitignore
```

## Tools and hardware
- Xilinx Vivado
- Verilog HDL
- Digilent Nexys A7 (XC7A100T-CSG324-1)

## How to run
1. Create a new RTL project in Vivado and select the XC7A100T-CSG324-1 device.
2. Add `src/counter.v` as a design source and set `counter_top` as the top module.
3. Add `sim/counter_tb.v` as a simulation source and set `counter_tb` as the simulation top.
4. Add `constraints/counter.xdc` as the constraints file.
5. Run behavioral simulation to check counting, display decoding, rollover and reset.
6. Run synthesis and implementation, then generate the bitstream.
7. Connect the board and program the device through Hardware Manager.

## Verification
The testbench uses a reduced clock divisor of 4 for faster simulation. It checks reset, counts 1–15, compares the seven-segment patterns, checks rollover to zero, and tests reset during counting. A successful run reports `ALL TESTS PASSED!`.

## Hardware behavior
The 100 MHz board clock is divided into an enable pulse every 50,000,000 cycles by default, giving approximately two count increments per second. Press the center button to reset the count to zero. The first display digit shows hexadecimal values 0–F.

## Project context
Digital System Design (EE3205), Department of Electrical and Electronic Engineering, University of Sri Jayewardenepura.
