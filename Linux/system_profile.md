# System Profile

Author: Prateek Singh Negi | Roll No: 2601410073

## Hardware & OS Specifications

| Component | Specification |
|-----------|---------------|
| CPU Model Name | AMD Ryzen 7 7445HS w/ Radeon 740M Graphics |
| CPU Cores | 6 cores / 12 threads (`lscpu` shows CPU(s): 12) |
| Total RAM | 7.4 GiB (`free -h`; the part of the computer's RAM that WSL can use) |
| Available RAM | 6.8 GiB (`free -h`, at the time of recording) |
| Primary Storage Size | 512 GB (physical drive; `lsblk` shows Ubuntu's virtual disk `sdd` as 1T) |
| Storage Type | SSD (`lsblk` shows ROTA 1 only because WSL virtualises the disk) |
| Operating System | Ubuntu 26.04.1 LTS (running on WSL2) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

> **Note:** These values were captured inside Ubuntu on WSL2 (Windows Subsystem for Linux). `free -h` shows only the memory WSL may use, and `lsblk` shows WSL's virtual disks, which report ROTA 1 here; the physical 512 GB drive is an SSD, as shown in Windows Task Manager.

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 / 2 | 37 | 1 |
| 2 | 37 / 2 | 18 | 1 |
| 3 | 18 / 2 | 9 | 0 |
| 4 | 9 / 2 | 4 | 1 |
| 5 | 4 / 2 | 2 | 0 |
| 6 | 2 / 2 | 1 | 0 |
| 7 | 1 / 2 | 0 | 1 |

Read the remainders from bottom to top: **75 (decimal) = 1001011 (binary)**

Check: 64 + 8 + 2 + 1 = 75

### Binary 110101 to Decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**, so **110101 (binary) = 53 (decimal)**

### Why binary?

Computers use binary because their circuits have two reliable states, on and off (high and low voltage), which are simple and dependable to build in hardware.
