# System Profile

Author: Prateek Singh Negi | Roll No: 2601410073

## Hardware & OS Specifications

> Fill the right-hand column using: `lscpu`, `free -h`, `lsblk`, `uname -a`, `cat /etc/os-release`

| Component | Specification |
|-----------|---------------|
| CPU Model Name | [from `lscpu` -> "Model name"] |
| CPU Cores | [from `lscpu` -> "CPU(s)"] |
| Total RAM | [from `free -h` -> Mem total] |
| Available RAM | [from `free -h` -> Mem available] |
| Primary Storage Size | [from `lsblk` -> SIZE of main disk] |
| Storage Type | [SSD or HDD; ROTA=0 in `lsblk -d -o NAME,ROTA` means SSD] |
| Operating System | [from `/etc/os-release` -> PRETTY_NAME] |
| Kernel Version | [from `uname -a` / `uname -r`] |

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
