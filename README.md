# Happy_Birthday_design_problem

## Overview

A synthesizable Verilog digital system implementing a **Serial Transmitter and Receiver (TX-RX)** operating on a shared **10 kHz system clock**.

The transmitter continuously streams 10-bit counter words in LSB-first order. The receiver detects the encoded date of birth (February 27) using overlapping pattern matching, counts the detected occurrences, and latches the result to a 4-digit seven-segment display once every second.

## 1. Birthday Encoding Format

| Field | Bit Width | Description | Value | Binary |
|---|---:|---|---:|---|
| Month | 4 bits | Month number | 2 (February) | 0010 |
| Date | 5 bits | Date of the month | 27 | 11011 |
| Total Pattern | 9 bits | Month + Date | 91 (`9'h05B`) | `001011011` |

**Encoded Birthday Pattern:** `9'b001011011`

## 2. System Architecture

The design consists of the following main blocks:

- **TX Block:** Generates 10-bit counter words and transmits them serially, LSB first.
- **RX Block:** Receives serial data and shifts it into a 9-bit shift register.
- **Pattern Detector:** Detects the February 27 encoded pattern with overlapping pattern matching.
- **Hit Counter:** Counts the number of detected birthday patterns.
- **Timer:** Generates a one-second update interval using the 10 kHz clock.
- **BCD to 7-Segment Decoder:** Converts the display data into seven-segment output signals.
- **Top Module:** Integrates the transmitter and receiver blocks.

## 3. Design Specifications

| Parameter | Specification |
|---|---|
| Design language | Verilog HDL |
| Clock frequency | 10 kHz |
| Birthday month | February (2) |
| Birthday date | 27 |
| Pattern width | 9 bits |
| Transmitter word width | 10 bits |
| Transmission order | LSB first |
| Pattern detection | Overlapping |
| Display | 4-digit seven-segment |
| Update interval | 1 second |

## 4. Project Directory Structure

```text
Happy_Birthday_design_problem/
│
├── Output Images/
│   └── img1.png
│
├── RTL/
│   ├── bcd_to_7seg.v
│   ├── rx_block.v.txt
│   ├── top_module.v.txt
│   └── tx_block.v.txt
│
├── Testbench/
│   └── tb_happy_birthday.v
│
└── README.md
```

## 5. Tools and Technologies

- **HDL:** Verilog HDL
- **Online Design Platform:** EDA Playground
- **Simulator:** Icarus Verilog
- **Design Approach:** RTL Design
- **Verification:** Testbench-based Functional Simulation
- **Digital Concepts:** Serial Communication, Shift Registers, Counters, Pattern Detection, BCD and Seven-Segment Display

## 6. Output

Simulation output and design results are available in the `Output Images` folder.

## 7. Key Learning Outcomes

- Understanding serial transmitter and receiver architecture.
- Designing shift registers and counters.
- Implementing overlapping sequence detection.
- Integrating multiple RTL modules.
- Understanding BCD conversion and seven-segment display interfacing.
- Developing synthesizable Verilog designs.

## 8. Repository

[Happy Birthday Design Problem – GitHub](https://github.com/baliyanpushpa521-lab/Happy_Birthday_design_problem)

---
