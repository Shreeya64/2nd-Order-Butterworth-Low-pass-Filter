# 2nd-Order-Butterworth-Low-pass-Filter
## Overview
Implementation of a 2nd-order Butterworth low-pass filter
with a cutoff frequency of 500 Hz and sampling frequency
of 2 kHz in verilog. Generated the sample rate from the 100 MHz clock with a counter-based enable pulse. This keeps the design in a single clock domain, avoiding a derived clock. The coefficients came from MATLAB, and a counter-based sample enable sets the 2 kHz rate. The design was verified with a bit-exact MATLAB model and a file-based testbench

## Design Specifications
- Filter: 2nd-order Butterworth LPF
- Cutoff Frequency: 500 Hz
- Sampling Frequency: 2 kHz
- Arithmetic: 16-bit fixed-point

## Implementation
- MATLAB- based filter design
- Verilog- RTL implementation
- Testbench- based verification

## Repository Structure
- matlab code/: MATLAB design files
- rtl/: Verilog source files
- testbench/: Verification files
- values/: Input and output data

## Project Modules
- lpf_butter.v- verilog filter design
- tick.v- sampling speed
- lpf_butter_tb.v- testbench of filter
- input_v.txt- quantized input for filter
- output_v.txt- quantized output of the verilog implementation
- output.txt- output of maltab implementation
- outputr.txt- rounded values of the output from matlab
- lpf_butter.m- matlab filter design

## Tools
- MATLAB
- AMD Vivado
- Languages- Verilog, MATLAB

## Author
- SHREEYA SAHOO
