# Implementation of XADC in FPGA BASYS3 Board

## Project Overview
<br>
This project implements analog voltage measurement using the Xilinx XADC (Analog-to-Digital Converter) available on the Basys 3 FPGA development board. The digitized analog input is processed using Verilog HDL modules and displayed on the onboard seven-segment display. ILA is also used to monitor the internal signals.

## Hardware Platform
- FPGA Board: Digilent Basys 3
- Development Tool: Xilinx Vivado
- Hardware Description Language: Verilog HDL

## Repository Structure
`rtl/` – Verilog source files.
`constraints/` – FPGA constraint files.

## Project Modules
- xadc2.v - XADC interface with ILA
- xadc_bcd.v - XADC interface without ILA
- bin2dec.v - Binary-to-decimal conversion 
- counter.v - Counter module 
- freq_div.v - Frequency divider 
- seg_7.v - Seven-segment display controller
- xadc_bcd.xdc- constraint
- xadc2.xdc- constraint

## Constraints
The `constraints/` directory contains the XDC constraint files used for FPGA pin assignments and configuration.

## Tools Used
- Verilog HDL
- AMD Vivado
- Basys 3 FPGA Development Board

## Author
- Shreeya Sahoo
