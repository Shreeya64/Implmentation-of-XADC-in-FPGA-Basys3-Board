\# Basys 3 XADC Voltage Monitor



\## Project Overview

This project implements analog voltage measurement using the Xilinx XADC (Analog-to-Digital Converter) available on the Basys 3 FPGA development board.



The digitized analog input is processed using Verilog HDL modules and displayed on the onboard seven-segment display.



\## Hardware Platform

\- FPGA Board: Digilent Basys 3

\- FPGA: Artix-7

\- Development Tool: Xilinx Vivado

\- Hardware Description Language: Verilog HDL



\## Project Modules



| File | Description |

|---|---|

| xadc2.v | XADC interface |

| xadc\_bcd.v | XADC data conversion |

| bin2dec.v | Binary-to-decimal conversion |

| counter.v | Counter module |

| freq\_div.v | Frequency divider |

| seg\_7.v | Seven-segment display controller |



\## Constraints

The `constraints/` directory contains the XDC constraint files used for FPGA pin assignments and configuration.



\## Repository Structure

\- `rtl/` – Verilog source files.

\- `constraints/` – FPGA constraint files.



\## Tools Used

\- Verilog HDL

\- Xilinx Vivado

\- Basys 3 FPGA Development Board



\## Author

Shreeya Sahoo

