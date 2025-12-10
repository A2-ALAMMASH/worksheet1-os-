# Operating Systems – Worksheet 1  


This repository contains my solutions for **Worksheet 1 – An Echo of Assembler**, using NASM assembly together with a C driver. All programs follow the required calling convention and use the provided `asm_io` I/O library.

---

## Project Structure
![alt text](<Screenshot 2025-12-10 104050.png>)

---

## Building

From the root directory:

```bash
make
This produces the following executables:

task1

task1_2

task2_name

task2_array

task2_range

Run programs normally:
./task1
./task1_2
./task2_name
./task2_array
./task2_range

Clean all outputs:
make clean
```
# Task Summaries
### Task 1 – Add two global integers

task1.asm
Loads two integers from .data, adds them, prints the result using print_int, and returns 0.

### Task 1.2 – Interactive sum

task1.2.asm
Prompts the user for two integers using print_string + read_int, computes the sum, and prints it.


# Task 2 – Loops, Conditionals, and Arrays
### 1. Array 1..100 + total sum

task2_array_sum.asm
Initializes an array with values 1..100 using a loop with ECX, sums all elements, and prints the total (5050).

### 2. Name loop with input validation

task2_name_loop.asm
Reads a name using read_char, reads an integer n, validates:

50 < n < 100

If valid: prints Welcome, <name> exactly n times.
If invalid: prints an error message.

### 3. Range sum with validation

task2_range_sum.asm
Initializes the array 1..100, reads low and high, validates:

1 ≤ low ≤ high ≤ 100

If valid: sums array[low..high] and prints the result.
Otherwise prints Invalid range!.

# Makefile Overview
The Makefile builds all .asm files using NASM (-f elf) and compiles the shared C driver (-m32 -c). Each task is linked with asm_io.o and driver.o. The default target all builds every executable.

# Notes

All assembly functions follow the required asm_main interface and are called directly from driver.c.

I/O functions (print_int, print_string, print_nl, read_int, read_char) come from asm_io.asm.

The project uses enter/leave, pusha/popa, and standard calling conventions to keep registers consistent when calling C functions.

# Screenshots
![alt text](<Screenshot 2025-12-10 085841.png>)

![alt text](<Screenshot 2025-12-10 085915-1.png>)

![alt text](<Screenshot 2025-12-10 085950.png>)

![alt text](<Screenshot 2025-12-10 090122.png>)

![alt text](<Screenshot 2025-12-10 090152.png>)
# This completes Worksheet 1