# Basic File Encryption/Decryption using Verilog

## Description

This project demonstrates the basic concept of
data encryption and decryption using Verilog HDL.

An XOR-based operation is used to demonstrate
a simple hardware encryption/decryption mechanism.

## Working Principle

Encryption:

Encrypted Data = Original Data XOR Key

Decryption:

Original Data = Encrypted Data XOR Key

## Features

1. 8-bit data processing
2. 8-bit encryption key
3. Encryption mode
4. Decryption mode
5. XOR-based processing
6. Clock input
7. Reset input
8. Operation completion signal

## Mode

mode = 0
Encryption

mode = 1
Decryption

## Example

Input:

01001000

Key:

00101101

Encrypted:

01100101

Decryption:

01100101 XOR 00101101

= 01001000

## Files

file_crypto.v
- Main Verilog design

file_crypto_tb.v
- Testbench

README.md
- Project documentation

## Tools Used

- VS Code
- Verilog HDL
- Icarus Verilog
- GTKWave

## Concepts Used

- XOR operation
- Data encryption concept
- Data decryption concept
- Registers
- Clock
- Reset
- Testbench
