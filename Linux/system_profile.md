# System Hardware & OS Profile

| Component | Specification |
|---|---|
| CPU Model Name & Cores | 13th Gen Intel(R) Core(TM) i7-1355U (10 Cores, 12 Threads) |
| Total RAM & Available RAM | 16.0 GB Total / 11.4 GB Available |
| Primary Storage Size & Type | 512 GB NVMe PCIe Gen4 SSD |
| Operating System & Kernel Version | Windows 11 Home (24H2) / WSL2 Linux 5.15.167.4-microsoft-standard-WSL2 |

## Binary Number Representation

### 1. Decimal 75 to Binary (repeated division by 2)

```
75 ÷ 2 = 37 remainder 1   (LSB)
37 ÷ 2 = 18 remainder 1
18 ÷ 2 = 9  remainder 0
9  ÷ 2 = 4  remainder 1
4  ÷ 2 = 2  remainder 0
2  ÷ 2 = 1  remainder 0
1  ÷ 2 = 0  remainder 1   (MSB)
```

Reading the remainders bottom to top: **75 (base 10) = 1001011 (base 2)**

### 2. Binary 110101 to Decimal (positional weight method)

```
110101 = (1×2^5) + (1×2^4) + (0×2^3) + (1×2^2) + (0×2^1) + (1×2^0)
       = 32 + 16 + 0 + 4 + 0 + 1
       = 53
```

**110101 (base 2) = 53 (base 10)**

### 3. Why computers use binary

Computers use binary because digital circuits are built from transistors that reliably represent two voltage states, ON (1) and OFF (0), which minimises signal interference and keeps logic operations accurate.
