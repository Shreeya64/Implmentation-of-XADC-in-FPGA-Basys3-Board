#Implementation of XADC in FPGA BASYS3 Board

##Project Overview
<br>
This project implements analog voltage measurement using the Xilinx XADC (Analog-to-Digital Converter) available on the Basys 3 FPGA development board. The digitized analog input is processed using Verilog HDL modules and displayed on the onboard seven-segment display. ILA is also used to monitor the internal signals.

##Hardware Platform
<br>
FPGA Board: Digilent Basys 3
<br>
Development Tool: Xilinx Vivado
<br>
Hardware Description Language: Verilog HDL

##Project Modules
<br>
xadc2.v - XADC interface with ILA
<br>
xadc_bcd.v - XADC interface without ILA
<br>
bin2dec.v - Binary-to-decimal conversion 
<br>
counter.v - Counter module 
<br>
freq_div.v - Frequency divider 
<br>
seg_7.v - Seven-segment display controller 

##Constraints
<br>
The `constraints/` directory contains the XDC constraint files used for FPGA pin assignments and configuration.

##Repository Structure
<br>
`rtl/` – Verilog source files.
<br>
`constraints/` – FPGA constraint files.

##Tools Used
<br>
Verilog HDL
<br>
Xilinx Vivado
<br>
Basys 3 FPGA Development Board

##Author
<br>
Shreeya Sahoo
