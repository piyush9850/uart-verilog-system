# UART Transmitter and Receiver in Verilog

## Overview

This project implements a complete UART (Universal Asynchronous Receiver Transmitter) system in Verilog HDL.

The design includes both UART Transmitter (TX) and UART Receiver (RX) modules along with a loopback verification testbench.

The project was developed and simulated using Xilinx Vivado.

---

## Features

* UART Transmitter (TX)
* UART Receiver (RX)
* Baud Rate Generator
* PISO (Parallel-In Serial-Out)
* SIPO (Serial-In Parallel-Out)
* FSM-Based TX Control
* FSM-Based RX Control
* Loopback Verification
* Start Bit Detection
* Stop Bit Verification
* LSB First Transmission
* Behavioral Simulation in Vivado

---

## UART Frame Format

| Start Bit | Data Bits         | Stop Bit |
| --------- | ----------------- | -------- |
| 0         | D0-D7 (LSB First) | 1        |

Configuration:

* 8 Data Bits
* No Parity
* 1 Stop Bit (8N1)

---

## Project Structure

rtl/

* TX.v
* RX.v
* PISO.v
* SIPO.v
* baud.v

tb/

* UART_LOOPBACK_TB.v

---

## Verification

Loopback testing was performed by connecting:

TX → UART Wire → RX

Simulation Result:

Input Data  : 8'b10110010

Received Data : 8'b10110010

Status : PASS

---

## Tools Used

* Verilog HDL
* Vivado 2025.2
* XSim Simulator

---

## Future Improvements

* TX Busy Flag
* TX Done Flag
* Framing Error Detection
* Parity Support
* FIFO Buffer Integration
* AXI Interface Support

---

## Author

Piyush Choudhary
Electronics and Communication Engineering
