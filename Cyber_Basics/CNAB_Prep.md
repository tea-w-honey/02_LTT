# CNAB (CAO Nov 02)
## What's in it
- Malware type based on behavior
- Bash(/Powershell) reading and interpreting
- Heavier Focus on Unix
- Netflow Outputs
    - Netstat/SS output (is this secure/ What is happening)
- Number conversions, TCP Handshake, ETC.
- No Boot, No OSI, No Routing topology or Routing protocol, Low focus on Ports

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

### Boolean Logic
### Raven Matricies

----

## Mod 2: Computer Arch


----

## Mod 3: Networking


----

## Mod 4: Windows


----

## Mod 5: Linux

## Mod 6: Programming and Commands
