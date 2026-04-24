# DIGITAL LOGIC DESIGN & HDL LAB - VERILOG PROJECT

### STUDENT INFORMATION
* **Name:** Aditya Vikram Singh
* **Student ID:** SAU/FET/DBM(CSE)/2025/008
* **Program:** Dual Degree B.Tech + M.Tech (CSE)

---

### OVERVIEW
This project contains a comprehensive set of Verilog HDL programs developed for the Digital Logic Lab. It covers both combinational and sequential logic circuits, ranging from basic multiplexers to advanced flip-flops and latches.

### DESIGN FEATURES
1. **Complete Implementation**: Full Verilog HDL source code for each logic circuit.
2. **Professional Testbenches**: Automatic truth table reporting for instant verification.
3. **Waveform Support**: Integrated VCD dump functionality for GTKWave visualization.

---

### TOOLS USED
* **Icarus Verilog** (Compiler & Simulator)
* **GTKWave** (Waveform Viewer)

### HOW TO RUN SIMULATIONS
To run any experiment, follow these steps in your terminal:

1. **Compile**: `iverilog -o sim_output design_file.v testbench_file.v`
2. **Simulate**: `vvp sim_output`
3. **Visualize**: `gtkwave waveform_file.vcd`

---

### EXPERIMENT LIST
* **Experiment 10**: 2x1 Multiplexer
* **Experiment 11**: 8x1 Multiplexer
* **Experiment 12**: 8x1 Multiplexer using 2x1 Multiplexer
* **Experiment 13**: 1x8 Demultiplexer
* **Experiment 14**: 8x3 Encoder
* **Experiment 15**: 4x2 Priority Encoder
* **Experiment 16**: 4-Bit Magnitude Comparator
* **Experiment 17**: Parity Generators & Checkers
    * (i) Even Parity Generator
    * (ii) Odd Parity Generator
    * (iii) Even Parity Checker
    * (iv) Odd Parity Checker
* **Experiment 18**: RS Latch using NOR Gates
* **Experiment 19**: RS Latch using NAND Gates
* **Experiment 20**: Flip-Flops & Latches
    * (i) SR Flip-Flop
    * (ii) JK Flip-Flop
    * (iii) D Flip-Flop
    * (iv) T Flip-Flop
    * (v) Master-Slave D Flip-Flop
    * (vi) D Latch
