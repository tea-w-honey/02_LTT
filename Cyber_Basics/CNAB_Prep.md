<a id="top"></a>
# CNAB (CAO Nov 02)
## What's in it
- Malware type based on behavior
- Bash(/Powershell) reading and interpreting
- Heavier Focus on Unix
- Netflow Outputs
    - Netstat/SS output (is this secure/ What is happening)
- Number conversions, TCP Handshake, ETC.
- No Boot, No OSI, No Routing topology or Routing protocol, Low focus on Ports

**Table of Contents**

1. [Numbers and Logic](#mod-1-numbers-and-logic)
2. [Computer Architecture](#mod-2-computer-arch)
3. [Networking](#mod-3-networking)
4. [Windows](#mod-4-windows)
5. [Linux](#mod-5-linux)
6. [Programming and Commands](#mod-6-programming-and-commands)
----

## Mod 1: Numbers and Logic
### Binary, Octal, Decimal, and Hex numbers
| Base | Name  | Values |
|------|-------|--------|
|  2   |Binary |   0-1  |
|  8   |Octal  |   0-7  |
| 10   |Decimal|   0-9  |
| 16   |Hex    | 0-9,A-F|

- Binary
    - Uses 2^x in groupings of 8 (for a Byte)
    - Every Byte is made of 2 Nibbles
    - Every Nibble is made of 4 Bits
- Octal
    - Octal Uses 3 Binary 'Bits'
- Decimal
    - Common Base
- Hex
    - Uses 4 Binary 'Bits'
    - Direct Translation to Binary
    - Uses 0x... or x... for representation
    - Hex numbers are 8-Bit numbers
        - A single Hex number is 2 digits. (I.E. 00 or AB)
- Examples:
    - Convert 0111 to Decimal
        1. Take the 1'd Bits and add them together
        2. 0111 == 0+4+2+1 == 7
    - 321base8 to Decimal
        1. (3*8^2) + (2*8^1) + (1*8^0)
        2. (3*64) + (2*8) + (1*1)
        3. 192+16+1 = 201
    - 321 base8 to Binary
          1. Create groups of Binary in sections of 3
             <table>
               <tr><td>4</td><td>2</td><td>1</td><td>4</td><td>2</td><td>1</td><td>4</td><td>2</td><td>1</td></tr>
               <tr><td>0</td><td>1</td><td>1</td><td>0</td><td>1</td><td>0</td><td>0</td><td>0</td><td>1</td></tr>
             </table>
          2. Convert to Standard Byte format (any extra numbers get added to their own new Byte)
    - 7E to Decimal (simple path)
        1. Convert each digit to its Binary
         <table>
           <tr><td>8</td><td>4</td><td>2</td><td>1</td><td>8</td><td>4</td><td>2</td><td>1</td></tr>
           <tr><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td></tr>
         </table>
        2. Treat as a whole Byte
         <table>
           <tr><td>128</td><td>64</td><td>32</td><td>16</td><td>8</td><td>4</td><td>2</td><td>1</td></tr>
           <tr><td>0</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>1</td><td>0</td></tr>
         </table>
        3. Add 1'd bits together like with Binary conversion
         - 0+64+32+16+8+4+2+0 == 126
    3. Add 1'd Bits together Like with Binary conversion
        - 0+64+32+16+8+4+2+0 == 126

### Data Unit Sizes
**Decimal (SI) Units - Powers of 1000**  
| Unit           | Value in Bytes    |
|----------------|-------------------|
| Byte (B)       | 1                 |
| Kilobyte (KB)  | 1,000             |
| Megabyte (MB)  | 1,000,000         |
| Gigabyte (GB)  | 1,000,000,000     |
| Terabyte (TB)  | 1,000,000,000,000 |
| Petabyte (PB)  | 1,000,000,000,000,000 |

**Binary (IEC) Units - Powers of 1024**  
| Unit            | Value in Bytes    |
|-----------------|-------------------|
| Byte (B)        | 1                 |
| Kibibyte (KiB)  | 1,024             |
| Mebibyte (MiB)  | 1,048,576         |
| Gibibyte (GiB)  | 1,073,741,824     |
| Tebibyte (TiB)  | 1,099,511,627,776 |

**Decimal (SI) bits - Powers of 1000**  
| Unit         | Value in Bits |
|--------------|---------------|
| Bit (b)      | 1             |
| Kilobit (Kb) | 1,000         |
| Megabit (Mb) | 1,000,000     |
| Gigabit (Gb) | 1,000,000,000 |

### Boolean Logic
- Operates off the principle of 1 == True and 0 == False

| Operator | Symbol(s)   | What It Does                                                          |
|----------|-------------|----------------------------------------------------------------------|
| AND      | `&&` `&`    | True only if **both** inputs are true (1 only if both bits are 1)     |
| OR       | `\|\|` `\|` | True if **at least one** input is true (1 if either bit is 1)         |
| NOT      | `!` `~`     | Inverts the input (0→1, 1→0)                                          |
| XOR      | `^`         | True if inputs **differ** (1 if exactly one bit is 1)                 |
| NAND     | —           | NOT AND — false only if both inputs are true                         |
| NOR      | —           | NOT OR — true only if both inputs are false                         |
| XNOR     | —           | NOT XOR — true if inputs are the **same**                           |
| Left shift  | `<<`     | Shifts bits left, filling with 0 (each shift ×2)                     |
| Right shift | `>>`     | Shifts bits right (each shift ÷2, dropping low bits)                 |

Examples:

```
1. AND (&) — 1 only where both bits are 1
     1 1 0 0 1 0 1 0   (0xCA = 202)
   & 1 0 1 1 0 1 0 0   (0xB4 = 180)
   -----------------
     1 0 0 0 0 0 0 0   (0x80 = 128)

2. OR (|) — 1 where either bit is 1
     1 1 0 0 1 0 1 0   (0xCA = 202)
   | 1 0 1 1 0 1 0 0   (0xB4 = 180)
   -----------------
     1 1 1 1 1 1 1 0   (0xFE = 254)

3. XOR (^) — 1 only where the bits differ
     1 1 0 0 1 0 1 0   (0xCA = 202)
   ^ 1 0 1 1 0 1 0 0   (0xB4 = 180)
   -----------------
     0 1 1 1 1 1 1 0   (0x7E = 126)
```

### Raven Matricies
- Log Puzzles Designed to test ability to logically solve problems
- Puzzles consist of a 3x3 grid
- Solved Left to Right, Top to Bottom
    - Typically contains some variation of Circles, Rectangles, Arrows, and Triangles. Of Sizes Small, Medium, and Large. Rotated Some ammount with different line weights or styles
- Can be helpful to think of certain tables with Boolean operators or through Mathmatic operations.
- Have approx 1 min per question (attempt to solve in 30secs), Solve just enough to get the answer

----

## Mod 2: Computer Arch
[Return to top](#top)


----

## Mod 3: Networking
[Return to top](#top)

----

## Mod 4: Windows
[Return to top](#top)

----

## Mod 5: Linux
[Return to top](#top)

----

## Mod 6: Programming and Commands
[Return to top](#top)




