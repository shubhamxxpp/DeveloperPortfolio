# System Profile & Binary Representation

**Student:** Shubham Yadav | **Roll No:** 2601060202 | **Class:** BCA (AI & Data Science) Sec B

## 1. Workstation Hardware Specifications

| Component | Specification |
| :--- | :--- |
<!-- HW_START -->
| **CPU Model Name and Cores** | (run HELPERS/collect_evidence.sh to fill from `lscpu`) |
| **Total RAM and Available RAM** | (run HELPERS/collect_evidence.sh to fill from `free -h`) |
| **Primary Storage Size and Type** | (run HELPERS/collect_evidence.sh to fill from `lsblk`) |
| **Operating System and Kernel** | (run HELPERS/collect_evidence.sh to fill from `uname -a`) |
<!-- HW_END -->

## 2. Binary Number Representation (Long Method)

### Part A: Decimal 75 to Binary (Repeated Division by 2)

| Step | Operation (Dividend / 2) | Integer Quotient | Remainder (Bit) | Bit Significance |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 75 / 2 | 37 | 1 | LSB (2^0) |
| 2 | 37 / 2 | 18 | 1 | 2^1 |
| 3 | 18 / 2 | 9 | 0 | 2^2 |
| 4 | 9 / 2 | 4 | 1 | 2^3 |
| 5 | 4 / 2 | 2 | 0 | 2^4 |
| 6 | 2 / 2 | 1 | 0 | 2^5 |
| 7 | 1 / 2 | 0 | 1 | MSB (2^6) |

Reading the remainders from bottom to top: **75 (base 10) = 1001011 (base 2)**

Verification: 64 + 0 + 0 + 8 + 0 + 2 + 1 = 75

### Part B: Binary 110101 to Decimal (Positional Weight Method)

| Bit Index (from right) | 5 (MSB) | 4 | 3 | 2 | 1 | 0 (LSB) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Binary Digit | 1 | 1 | 0 | 1 | 0 | 1 |
| Positional Weight | 32 | 16 | 8 | 4 | 2 | 1 |
| Weighted Product | 1 x 32 = 32 | 1 x 16 = 16 | 0 x 8 = 0 | 1 x 4 = 4 | 0 x 2 = 0 | 1 x 1 = 1 |

Sum: 32 + 16 + 0 + 4 + 0 + 1 = **53 (base 10)**

### Why Computers Use Binary Internally

Computers use binary internally because digital electronic circuits and transistors operate using two reliable, distinct voltage states (ON/HIGH = 1 and OFF/LOW = 0), which prevents signal distortion and simplifies Boolean logic gate design.
