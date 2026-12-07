# Linux System Profile

## 1. Introduction

This document contains the system information collected using Linux commands in Ubuntu running through Windows Subsystem for Linux (WSL 2).

## 2. System Specifications

| Component | Details |
|---|---|
| Processor | 11th Gen Intel Core i5-1135G7 @ 2.40GHz |
| CPU Architecture | x86_64 |
| Logical CPUs | 8 |
| CPU Cores | 4 |
| Threads per Core | 2 |
| CPU Vendor | GenuineIntel |
| RAM available to WSL | 3.7 GiB |
| RAM Used | 1.1 GiB |
| RAM Available | 2.6 GiB |
| Swap Memory | 1.0 GiB |
| Storage Environment | Virtual Disks |
| Linux Kernel | 6.18.58.1-microsoft-standard-WSL2 |
| Environment | Ubuntu on WSL 2 |

### Storage Device Information

| Device | Size | Type |
|---|---:|---|
| sda | 722.9 MB | Virtual Disk |
| sdb | 97.4 MB | Virtual Disk |
| sdc | 1 GB | Virtual Disk |
| sdd | 1 TB | Virtual Disk |

Note: Storage devices shown are virtual disks exposed by WSL and may not represent the physical storage configuration of the laptop.

## 3. Linux Commands Used

The following commands were executed to collect system information:

1. `lscpu` – Displays CPU architecture, processor model and CPU details.
2. `free -h` – Displays RAM and swap memory usage.
3. `lsblk -o NAME,SIZE,TYPE,ROTA,MODEL` – Displays storage devices and their properties.
4. `uname -a` – Displays Linux kernel and system information.
5. `ls -la ~` – Lists files and directories in the home directory, including hidden files.
6. `ps aux | head -10` – Displays the first ten entries of running process information.
7. `df -h` – Displays disk space usage of mounted filesystems.
8. `free -h` – Displays memory usage in a human-readable format.

## 4. Decimal to Binary Conversion

Convert decimal number 75 into binary.

Repeated division by 2:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top:

**75₁₀ = 1001011₂**

## 5. Binary to Decimal Conversion

Convert binary number 110101 into decimal.

Using positional weights:

| Binary Digit | Power of 2 | Value |
|---|---|---:|
| 1 | 2⁵ | 32 |
| 1 | 2⁴ | 16 |
| 0 | 2³ | 0 |
| 1 | 2² | 4 |
| 0 | 2¹ | 0 |
| 1 | 2⁰ | 1 |

Adding all values:

32 + 16 + 0 + 4 + 0 + 1 = 53

**110101₂ = 53₁₀**

## 6. Why Computers Use Binary

Computers use the binary number system because their electronic circuits operate using two distinguishable states, represented as 0 and 1. These states make storing, processing and transmitting digital information reliable and efficient.

## 7. Conclusion

Through this activity, Linux commands were used to collect system information and understand CPU, memory, storage and kernel details. Decimal-to-binary and binary-to-decimal conversions were also performed to understand how computers represent numerical data.