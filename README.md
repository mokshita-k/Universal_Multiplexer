# Parameterized Universal Multiplexer | Verilog HDL

## Overview

This project implements a **parameterized N:1 Universal Multiplexer** using Verilog HDL. The design supports configurable input width and number of input channels, making it scalable and reusable for different digital design applications.

The default configuration implements an **8:1 multiplexer with 4-bit wide inputs**, producing a 4-bit output based on a 3-bit select signal.

The design uses combinational logic with nested `for` loops to select and route the required input channel to the output.

## Design Specifications

| Parameter | Default Value | Description |
|---|---:|---|
| `width` | 4 | Width of each input channel |
| `n_input` | 8 | Number of input channels |
| Input bus (`I`) | 32 bits | Concatenated input channels |
| Select (`S`) | 3 bits | Selects one of the 8 inputs |
| Output (`Y`) | 4 bits | Selected input data |

## Architecture

- **Input:** A single packed input bus containing multiple input channels.
- **Selection:** A select signal determines which input channel is routed to the output.
- **Output:** The selected input channel is passed to the output without modification.

### Input Mapping

| Select (`S`) | Selected Input | Input Bus Range |
|---|---|---|
| 000 | Input 0 | `I[3:0]` |
| 001 | Input 1 | `I[7:4]` |
| 010 | Input 2 | `I[11:8]` |
| 011 | Input 3 | `I[15:12]` |
| 100 | Input 4 | `I[19:16]` |
| 101 | Input 5 | `I[23:20]` |
| 110 | Input 6 | `I[27:24]` |
| 111 | Input 7 | `I[31:28]` |

## RTL Implementation

The design is implemented using:
- Parameterized module declaration.
- `$clog2()` for calculating the select signal width.
- Nested `for` loops for input selection and bit-wise data assignment.
- Combinational `always @(*)` block.
- Default output assignment to prevent unintended latch inference.

## Verification

A separate Verilog testbench (`universalmux_tb.v`) is developed to verify the functionality of the design.

### Testbench Features

- Initializes all eight input channels with different 4-bit patterns.
- Iterates through all possible select combinations.
- Monitors input, select, and output signals.
- Generates a VCD waveform file for functional verification.

### Simulation Waveform

![Universal_Multiplexer Simulation Waveform](universalmux_waveform.png)

## Tools Used

- **HDL:** Verilog
- **Simulator:** Icarus Verilog
- **Waveform Viewer:** GTKWave
- **Version Control:** Git & GitHub

## Project Structure

```text
Universal-Multiplexer/
│
├── universalmux.v
├── universalmux_tb.v
├── universalmux.vcd
└── README.md
```

## Running the Simulation

Compile the RTL design and testbench:

```bash
iverilog -o universalmux_sim universalmux.v universalmux_tb.v
```

Run the simulation:

```bash
vvp universalmux_sim
```

View the generated waveform:

```bash
gtkwave universalmux.vcd
```

## Key Learning Outcomes

- Understanding parameterized RTL design.
- Implementing scalable multiplexer architectures.
- Using `$clog2()` for dynamic select-width calculation.
- Working with packed vectors and variable bit selection.
- Designing combinational logic using procedural loops.
- Developing testbenches for functional verification.
- Simulating and debugging Verilog designs using Icarus Verilog and GTKWave.

---

**Author:** Mokshita Khote  
**Domain:** Digital Design | RTL Design | Verilog HDL

*Part of my ongoing journey in digital design and ASIC/RTL development.*