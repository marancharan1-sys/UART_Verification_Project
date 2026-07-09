# UART Design Verification Plan

## Project Objective

Verify the functionality of a UART Transmitter using a SystemVerilog-based verification environment.

---

## DUT (Design Under Test)

UART Transmitter

---

## Features to Verify

### Reset
- Verify transmitter resets correctly.
- TX line returns to idle.

### Idle State
- TX remains HIGH when no transmission is active.

### Start Bit
- Verify start bit is LOW.

### Data Transmission
- Verify 8-bit data transmission.
- Verify LSB is transmitted first.

### Parity
- Verify parity disabled mode.
- Verify even parity.
- Verify odd parity.

### Stop Bit
- Verify stop bit is HIGH.

### Multiple Frames
- Verify back-to-back transmissions.

### Corner Cases
- 8'h00
- 8'hFF
- Consecutive transmissions
- Reset during transmission

---

## Verification Components

- Transaction
- Generator
- Driver
- Interface
- Monitor
- Reference Model
- Scoreboard

---

## Expected Result

The scoreboard shall compare the expected transaction from the reference model with the actual transaction reconstructed by the monitor.

All mismatches shall be reported as FAIL.