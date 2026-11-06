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

*Not heavy on Arch*

- Processors
    - What is it?
        - The brains
        - Execute instructions from programs
        - Handles Arithmetic operations, calculations, and data flow
    - Types:
        - RISC (Reduced Instruction Set Computing)
            - Commonly used on mobile devices
            - Smaller than CISC
            - Uses simplicity for speed
            - Runs cooler
            - Subtypes:
                - ARM (Advanced RISC Machine)
                - SPARC (Scalable Processor Architecture)
                    - Created by Sun Microsystems specifically for Solaris Servers (Obsolete version of unix)
        - CISC (Complex Instruction Set Computing)
            - More complex and used in Larger devices like PCs and servers
                - Subtypes:
                    - X86
                        - 16-bit X86
                            - 8086/8088, 80186/80188, 80286
                        - 32-bit X86
                            - I386/80386, I486/80486, I586/Pentium, I686/Pentium Pro
                        - 64-bit X86
                            - AMD K8, Intel 64
    - Processor Cores
        - Processor cores are responsible for executing instructions
        - Multi-core processors are able to handle multiple instructions at once
        - Processor Architecture Bit length
            - When Discussing Processor Arch, Bit-length is mentioned
            - May be: **8-bit**, **16-bit**, **32-bit**, and **64-bit**
            - Indicates the size of instructions that processor can handle
    - Processor Memory
        - Cache
            - L1, L2, and L3 Caches
            - Used to hold copies of data needed by the processor
            - Only available for a short time
        - Registers
            - Smallest Storage on a processor
            - Size of the Bit length
            - Stores instructions for current use
            - Two Types:
                - **GPR** - General Purpose Registers - Used for a wide range of purposes
                - **SPR** - Special Purpose Registers - Specific Purposes (program counter, instruction register, accumulator, etc.)
    - Instructions
        - Made up of **Assembly Code**
        - Used to perform Arithmetic, Logic ops, data movement, and more
        - Instructions are executed using the **Fetch-Decode-Execute Cycle (FDE Cycle)**
    - Threads
        - A series of instructions issued by a single program
        - Single Threaded processes issue instructions one at a time
        - Multi-Threaded processes can create and maintain multiple threads simultaneously
    - Clock Cycles
        - Used as a metric for processor operation
        - Measured in **GHz**
            - 3GHz clock speed -> Cycle completed in 0.33 Nanoseconds (or 3 billion Cycles per second)
        - Every Cycle is 1 instruction
- Storage and Memory
    - RAM (Random Access Memory)
        - **Volatile**
        - All programs will need to store space in memory to store variables
        - Virtual Memory Address that map to physical address
            - Programs don't know how much exists
        - 32-bit processors can only have 4GB of RAM
        - Stack and Heap
            - Stack Grows down in Memory (From highest Memory); Heap Grows up in memory (from lowest value)
                - Stack has a finite amount of space.
                - Each func in a program will temporarily use a part of the stack (Called a Stack Frame) and the program will return to the top of the Main() stack frame when the function is done.
                - Is the 'Workspace' of your memory. Stuff that is needed for the current project is readily available, but limited in space.
            - Heap
                - Is the 'Storage Closet'. Things that can be referenced later.
                - Built so that variables ask for what's needed dynamically
        - Page File (Windows) and Swap File (Linux)
            - A running process does not use RAM48
            - Data is only really in RAM if it's being used
            - Memory is split into 'Pages' that are typically 4KB chunks
            - Pages can span multiple processes
            - Pages can be moved to storage when not actively being used, and then moved back to memory when needed again.
    - Storage
        - **Non-Volatile**
    - Order of volatility
        - Computer forensics
        - More volatile data is typically:
            - Faster
            - Smaller
            - Closer to the processor
        - Volitile Data requires power in the system.
        - The Order:
            - Registers
            - Cache
            - Primary Memory
                - RAM
                - ROM (Read Only Memory): Holds Firmware (4-8MB), Uses a local battery
            - Storage (Secondary Memory)
                - HDD
                - SSD
            - External Memory
                - Thumb drives
                - External HDDs/SSDs
    - Physical VS Logical
        - Test Theory: 1 Corrector, 3 distractors
        - Physical Disk:
            - Platter (top and bottom accessible)
            - Tracks
            - Sectors (~4KB of data)
        - Partitions
            - Logical storage struct

----

## Mod 3: Networking
[Return to top](#top)

- TCP/IP and OSI Model
    - Used for Protocol/Application Development and Troubleshooting.
    - OSI was created after the internet and not every element fits perfectly into each layer.
    - The OSI Layers:
        - **Layer 7: Application**
            - Provide Network Services to the end user
            - PDU: **DATA**
            - Protocols: HTTP, FTP, SMTP
        - **Layer 6: Presentation**
            - Service Translation, Encryption, Compression
            - PDU: **DATA**
            - Protocols: Host Based Encryption, File Formats (jpeg, gif, png)
        - **Layer 5: Session**
            - Establish, Manage, and Terminate Communication Sessions (Simplex, Half-Duplex, Full-Duplex)
            - PDU: **DATA**
            - Protocols: NetBIOS, SMB, RPC
        - **Layer 4: Transport**
            - Data Segmentation, Error Control, Flow Control
            - PDU: **SEGMENT**
            - Protocols: TCP and UDP
        - **Layer 3: Network**
            - Route Packets to their Destination
            - PDU: **PACKET**
            - Protocols: IP, ICMP, Routing Protocols (OSPF, RIP, IGRP)
            - Devices: Routers and Smart Switches (Layer 3 Switch)
        - **Layer 2: Data Link**
            - Handles the Conversion from digit data to physical Data.
                - Two sub Layers: **Logical Link Control** (LLC) and **Media Access Control** (MAC)
                    - MAC Address: 48-Bit address containing 24-Bits for the OUI and 24-Bits for the NIC ID
            - PDU: **FRAME**
            - Protocols: Ethernet, 802.11, Bluetooth, Fiber
            - Devices: Switch and NIC (Network Interface Card)
        - Layer 1: Physical
            - Handles the Physical transmission of data
            - PDU: **BITS**
            - Protocols: None*
            - Devices: Hubs and Repeaters
- Network Protocols
    - The Standards that govern how apps and systems communicate
    - *Ensure familiarization with names, acronyms, ports, and purpose of common protocols*
    - Layer 5-7 Protocols
        - Protocols at these layers use Logical Ports to ensure data goes to the correct application
        - Protocols Map to Applications **BUT** are not applications themselves (think HTTPS to Firefox or Chrome)
    - DHCP (Dynamic Host Configuration Protocol)
        - UDP 67 for Server; UDP 68 for Client
        - Dynamic Assignment of IP address to systems
        - Assigns Using **DORA** (Discover, Offer, Request, Acknowlede) process
            - *APIPA* (Automatic Private IP Addressing)
                - 169.254.0.0/16
                - Used to allow a computer to only communicate with the DHCP server
    - NetBIOS
        - Windows Networking Suite
        - Consists of 3 Services
            - Name Service 137 UDP
            - Datagram Service 138 UDP (simplex service)
            - Session Service 139 TCP (Duplex service)
    - SMB
        - 445
        - Used to share Files between systems (windows shares)
        - Legacy SMB ran over NetBIOS
        - **SAMBA** provides Linux systems with SMB resources
    - Email Protocols
        - SMTP (Simple Mail Transfer Protocol) 25 (Email Server -> Email Server)
        - POP3 (Post office Protocol) 110
        - IMAP/S (Internet Mail Access Protocol) 143/993
    - DNS (Domain Name Service)
        - UDP 53 (Queries) / TCP 53 (Zone Transfers)
        - Provides Name Resolution for IP addresses
        - Follows a set hierarchy for Queries. (Local hosts file -> DNS Server -> TLD -> ETC)
        - Subject to redirection, MitM attacks, and Tunneling
            - Record Types
                - A: Address Record -> Maps to IPv4
                - AAAA: IPv6 Address Record -> Maps to IPv6
                - CNAME: Canonical Name -> Alias that points one name to another
                - MX: Mail Exchange -> ID's a mail server
                - NS: Name Server -> Identifies Servers
                - PTR: Pointer Record -> Reverse DNS Lookup (IP to Hostname)
                - TXT: Text Record -> Used for SPF, DKIM, DMARC
    - LDAP (Lightweight Directory Access Protocol)
        - Used to Communicate with Windows AD
        - Common Enumeration Vector
        - TCP/UDP 389 and TCP 636 (secure)
    - SSH
        - TCP 22
        - Secure Remote Command line Tool
    - Telnet
        - TCP 23
        - Depricated Remote Commandline Tool for Windows
        - Plaintext
    - FTP/TFTP
        - FTP: TCP 20 (Data) and TCP 21 (Control)
        - TFTP: UDP 69
        - File Transfer
        - Plaintext
    - HTTP/HTTPS (Hypertext Transfer Protocol)
        - 80 (HTTP) and 443 (HTTPS)
            - 8080 (HTTP Proxy) and 1443 (Alternate)
        - HTTP is plaintext
        - HTTPS uses TLS/SSL
        - Open HTTP/S port might indicate a webserver
- Layer 4 Protocols
    - TCP
        - Connection Oriented
        - Monitor for errors and connection
        - Flags:
            - Fin: Communication finished
            - Syn: Sync both machines
            - RST: Reset the communication
            - PSH: Data is being transmitted
            - ACK: Ack reciept of message
            - URG: Urgent Message
            - Flow Control ECI flag:
                - ECN: Explicit Congestion Notification
                - ECE: Explicit Congestion Echo
                - CWR: Congestion Widnow Reduced
        - Connection States:
            - Listen
            - Syn-Sent / Syn-Received
            - Established
            - Fin-Wait-1 / Fin-wait-2 / Last-ack
            - Closed / Close-Wait / Closing
            - Time-wait
        - TCP SEQ and ACK numbers
            - SEQ: Amount of Data Sent
            - ACK: Amount of Data Recieved
    - UDP
        - Connectionless
        - Does not monitor flow or errors
        - 'Fire and Forget'
    - Google protocol: UDP with 3 way handshake
- Layer 3 Protocols
    - ICMP
        - Diagnostic and Error reporting
        - Network Recon
        - Tracert/ping
        - Firewalls Block ICMP
        - Error Messages
            - Type 3
                0. Network Unreachable
                1. Host Unnreachable
                2. Protocol Unreachable
                3. Port Unreachable
                4. Fragmentation Needed & DF set
        - Tracert
            - Measure hop count between devices
            - Send a Packet with a TTL of 1
                - First router responds with ICMP Time Exceeded
                - Repeat increasing the TTL
- Layer 3
    - IPv4 (4 8-Bit octets)
        - CIDR subnet
            - Says how many bits are dedicated to the network
        - Classes
            - Class A: 0 - 127 (/8)
            - Class B: 128 - 191 (/16)
            - Class C: 192 - 223 (/24)
            - Class D: 224 - 239
            - Class E: 240 - 255
        - Private Ranges
            - Class A: 10.0.0.0/8
            - Class B: 172.16.0.0/12
            - Class C: 192.168.0.0/16
            - APIPA: 169.254.0.0/16
            - LO: 127.0.0.0/24
        - NAT and PAT
            - Used to MAP Private IPs to Public
            - NAT: ONE-to-ONE
            - PAT: Many-to-One (pairs by port)
- Layer 2
    - ARP
        - Standard ARP
            - Resolve IP to MAC
        - Reverse ARP
            - MAC to IPs
            - Obsolete (Not routable only returned IP)
        - Gratuitous ARP
            - Unsolicited ARP Response
- CISCO ACLS
    - Used to Filter Traffic at Layer 3*
    - Works on a First-Match Basis
    - Work Through ACLs Just Like a router (Top to Bottom)


----

## Mod 4: Windows
[Return to top](#top)
- Object oriented OS
- Designed to work in a Domain Env with Domain Services (LDAP, Kerberos, ETC)
- Differentiates Between Server and Workstation OS versions
- Windows Dev History
    - Prior to Windows was DOS (Disk Operating System)
    - Early Windows was 16-Bit. Moved to 32-Bit with NT (New Technology)
    - Windows NT created the Foundation for the Modern Windows ENV
    - 1981 (Microsoft interface manager) -> 1981 (MS DOS) -> 1985 (Windows 1) -> 1993 (Windows NT) -> 2001 (Windows XP)
- Windows NT
    - Developed in 1993
    - NTOSKRNL.exe (runs the kernel)
- Windows Kernel
    - The windows kernel is the core of Win OS
    - Sits between Hardware and User-mode software. Manages Low-Level operations like:
        - Process and Thread Management
        - Memory Management
        - I/O Ops
        - Hardware Abstraction
        - Security and Access Control
    - User Mode is a Restricted ENV
    - Kernel Protection Rings (Logical)
        - Ring 3: User Mode (Less Secure, More Restricted)
        - Ring 0: Kernel Mode (More Secure, Less Restricted)
    - Structure
        - ***User Mode***:
            - ***System Processes and Services***
                - System Processes
                    - **SMSS**: First user-mode process started by the windows kernel buring boot. Set's up session ENV
                    - **Winlogon**: The Logon process
                    - **Wininit**: Initialization Process
                        - **SCM** (Service Control Manager) | services.exe: Manages system services
                        - **LSA** (Local Security Authority) lsass.exe | Manages security and authentication
                        - **LSM** (Local Session Manager): Handles Session Connect and Disconnect
                    - **Explorer**: File Explorer. Connect User to the file system
                    - **Task Manager**: Manages Process. (start, stop, etc.)
                    - **WOW64**: Translates between 32 and 64-bit apps
            - ***User Applications***
            - ***Subsystems***
                - Generate User Mode System Calls as requested by apps
                - Handle Access to subsystem DLLs that expose core windows APIs
                - Process Communicate with the subsystem, the subsystem uses APIs to talk to the Native API
                - **WIN32** (**csrss.exe**, **conhost.exe**)
                    - Most common; Talks to NtDLL.DLL; supports gui, apps, handles I/O
                    - Client Server Runtime Subsystem (CSRSS)
                        - Handles Essential Functions of the Win32 subsystem
                    - CONHOST
                        - Acts as a middle man between CSRSS and User Apps
                        - Provides UAC and Management of UI for Apps
                        - Runs with user permissions rather than system
                - **POSIX/UNIX System** (legacy)
                - **WSL** (Windows Subsystem for Linux)
                    - Used to run Linux binaries on Windows 10
                - Common DLLs
                    - *Kernel32.dll* -> Basic OS Funcs (memory, threads, I/O)
                    - *Advapi32.dll* -> Advanced APIs (registry, services, security)
                    - *KERNELBASE.dll* -> Combination of Kernel32.dll and Advapi32.dll
                    - *User32.dll* -> GUI functions (windows, buttons, input)
                    - *GDI32.dll* -> Graphics rendering
            - ***Native API***
                - API and System Calls
                    - API (Application Programing Interface)
                        - How
                    - System Calls
                        - What
                - *NTDLL.dll*
                    - Used to communicate between user mode and kernel mode
                    - Translate to native windows API system calls
                - User Mode apps must go through the Native API and the Executive
                    - Takes system calls and translate what needs to happen
        - ***Kernel Mode***
            - The Kernel
                - Manages Low-Level ops
                    - Interprets Instructions
                    - Driver Management
                    - Processor Scheduling and Management
    - ***Hardware Abstraction Layer*** ( *HAL.dll* )
        - Acts as an interface between Hardware and the Kernel
        - Hides Hardware-Specific Differences (Like diferent motherboard chipsets)
        - Makes windows Portable across platforms (X86, X64, ARM, etc.)
- Windows File System
    - Uses either **FAT** or **NTFS**
    - ***File Allocation Table*** (FAT) (Legacy)
        - FAT12 - For 12-Bit Floppy systems
        - FAT16 - For 16-Bit Systems
        - FAT32 - For 32-Bit Systems; Common in Removeable Devices
            - Max file size of 4GB
        - XFAT - Allows for larger files
        - Structure
            - Boot Sector: Holds Boot Data
            - File Allocation Table: Metadata Entries
            - Root Directory: C:\
            - Clusters: Raw Data Clusters
    - ***New Technology File System*** (NTFS)
        - Used for 64-Bit systems
        - Supports
            - Permissions (ACLs)
            - Compression
            - Encruption (EFS)
            - Journaling (Metadata Logging)
            - Large Volume and File Support
        - Important Entries
            - The 27 Entries of the MFT (0-26) are reserved for use by the MFT
            - Used to hold MetaData about the drive itself
            - Metadata and Data Entries
                - $Standard_Information -> Timestamps, File Flags
                - $File_Name -> Actual name of the file, and Timestamps pulled from Standard_Info
                - $Data -> Data or Pointer to Data
                - $OBJECTID -> Unique ID
                - $SecurityDescripter -> Access Control
                - $Attribute_List -> Additional Attributes
            - 
- Enviromental Variables
    - Predefined Names that represent file paths
    - Represented by
        - %VARNAME%
    - Common Variables
        - %APPDATA%
        - %PATH%
        - %SYSTEMROOT%
        - %USERNAME%
        - %USERPROFILE%
        - %TEMP% or %TMP%
        - %RANDOM% -> outputs a random number between 0-32767
        - %COMPUTERnAME%
- Drives
    - Windows Partitioned Drives are called 'Volumes'
    - C is the default Volume Name, but is not required
        - Standard Starts at C and works down
        - A and B where used for floppy's
    - Remote volumes Start at Z and work up
- Core Directories
    - C:\
    - C:\Windows
    - C:\Windows\System32 -> Local of essential windows EXEs and DLLs
    - C:\Users -> User directory as of windows vista
    - C:\Documents and Settings\Users -> Legacy User Dir
    - 32 and 64 Bit Specific directories
        - C:\Program Files -> 64-Bit 3rd party software
        - C:\Program Files -> 32-Bit 3rd party software
    - Default Shares
        - Designed for admin purposes to see information about a system
        - ADMIN$ - C:\Windows
        - C$ - C:\
        - IPC$ - Null*
    - Remote Drives and Windows UNC
        - UNC is used to reference Remote Drives
        - ***Requires \\ at the start of a path***
        - `\\<IP or Hostname>\<Drive Name>\<File Path\>`
            - EX: \\GCIC-FS-01\C$\Users\BOB\Desktop\file.txt
        - Mapping Remote Drives
            - `Net use Z:\\FS01\Reports /persistent:yes`
- Windows Registry
    - Hierarchical Database that stores config settings and options for:
        - The OS
        - Installed Apps
        - User Profiles
        - Hardware Settings
    - Structured Similarly to a filesystem
        - Hive -> Keys -> Hold Values
    - Stored on Disk and Loaded into Memory as needed (Startup, Logon, Process/Service Startup)
    - Keys are unloaded when no longer needed, Except the hardware key
        - Hardware is theoretically changeable between startups, so a persistant config can cause issues
    - Primary Registry Keys
        1. ***HKLM***
            - Hold Config info for the local system
            - Only affects that specific machine
            - Subkeys
                - *BCD0000000*: Boot Config Database
                - *HARDWARE*
                - *SAM*
                - *SECURITY*
                - *SOFTWARE*
                - *SYSTEM*
            - 
        2. ***HKU***
            - Contains User Config Information
            - Changes only affect Key owner
            - Defined by SID not username
            - User SIDs (Security IDentifier)
                - EX: S-1-5-21-928374561-3478125698-1467893254-1001
                    - Breakdown
                        - S -> SID
                        - 1 -> Revision #
                        - 5 -> Authority Level 5=NT authority
                        - 21 -> User type
                            - 21: Standard User
                            - 20: Network Service
                            - 19: Local Service
                            - 18: System
                        - 928374561-3478125698-1467893254 -> 27 Digit Domain code Representing the Machine
                        - 1001 -> Relative ID
                            - 1000+ Standard User
                            - 500: Builtin Local Admin
                            - 501: Builtin Guest Account
                            - 512: Builtin Domain Admin
        - Derived Keys
            - Not True Registries, built by getting info from the other keys
            3. ***HKCU***
                - Shortcut to key of the current user
                - Derived from: HKU\Current User\
            4. **HKCR** (Hive Key Classes Root)
                - Used to associate file extensions with the applications meant to open them
                - combination of the outputs of 2 keys
                    - HKLM\Software\Classes\Root
                    - HKCU\Software\Classes\Root
            5. HKCC (Hive Key Current Config)
                - Used For Hardware Profiles (legacy windows XP)
                - Derived from: \HKLM\System\Current Control Set\Hardware Profiles\Current
- Logs
    - 3 Primary Windows Logs
        - ***APPLICATION***
            - Logs generated by apps
        - ***SYSTEM***
        - ***SECURITY***: Authentication
    - Event IDs
        - Event Log Codes are not sequential and organized by provider or in legacy order
        - Security logs 4000 or 5000
            - 46xx - logon/logoff
            - 1102 - Logs cleared
    - Windows XP Event IDs
        - Different from modern
- Windows ACLs
    - NOT the same as Network-Based ACLs
    - Concerned with Object Access Rights
    - 2 Types:
        - **DACL** (Discretionary Access Control List)
            - File and Object Access
            - Allow an objects owner to assign permissions to others
            - Permissions: *Read, Write, Read & Execute, Modify, Full Control*
        - **SACL** (System Access Control List)
            - Auditing
    - Iclude Access Control Entries (ACE) applied to objects
        - Types
            - *Allow, Deny, Injerited, Explicit*
- Kerberos
    - Single Sign-on (Centralized Authentication)
        - Prioritizes Convienence
    - Domain Controller (Key Distrubution Center)
        - Runs TGS (Ticket Granting Service)
    - Process
        1. User Sends Uname & Passwd + Encrypted Timestamp
        2. DC sends TGT (Ticket Granting Ticket)
        3. User Sends TGT to get ST (service Ticket) in order to get access to a server
        4. DC send ST
        5. User sends ST to the Server to access a service
        6. Repeat 3-5 as needed for each seperate service

----

## Mod 5: Linux
[Return to top](#top)

----

## Mod 6: Programming and Commands
[Return to top](#top)

- Basis of everything in computing
- For CNAB focus on concepts not syntax
- Programming Generations
    - Gen 1: Machine Language (binary)
    - Gen 2: Assembly
    - Gen 3: Compiled Languages (C, Python, Etc.)
- Data Types
    - Variables
        - A human readable name given to the address that holds a value.
        - EX:
            - `int four = 5`
                - the variable four holds the value 5
    - Arrays
        - Collection or list of elements (typically of the same type)
        - Data in arrays are called by the index (or position)
        - Data values in an array typically start at 0
        - Subtype*
            - Linked list
                - commonly a data structure built by the program that holds the next item in the sequence at a different memory address and the previous item holds a pointer to that address
    - Dictionaries (hash tables)
        - Holds key-value pairs that used to create associations
        - simplifies look up methods by placing items in order by value of their hash
- loops / iteration structures
    - Used to conduct an action a set number of times
    - Components
        - assignment of specific variable*
        - end condition
        - incriment or decrement of the variable*
    - Common loops include: **for**, **while**, and **do while**

- C Programming
    - Variables
        - require the declaration of the variable type before the name of the variable
        - common types: int, char, float, double, long
    - for loops
        - i++ / i--
        - EX:
```
for (int i = 0; i <= 10; i++) {
    printf("We are on loop: %d\n", i);
}
```

    - while loop
        - Commonly used within the context of a near infinate loop
        - EX:
```
#include <math.h>

int i = 0;
int a = 1;
while (i == 0) {
    if (a < 100) {
        a = pow(2,a);
    } else {
        i = 1;
    }
}
```
    - Escape characters in C strings
        - \n -> new line
        - \t -> tab
        - \0 -> null
        - \('|"|%) -> insert the literal character
- Bash Scripting
    - variables
        - assignement
            - num=5
        - calls requires a $
            - echo $num
    - Loops
        - for loop
            - var in $(ls ~/); do ls -la $var; done
        - while loop
            - while ping -c 1 $target; do echo "target is up"; done
                - Will continue while the ping command runs successfully
- Commands
    - Not nessecarily the syntax, but rather what the command does
    - Basic windows and linux commands
    - Usefull command reference webtool [ss64](www.ss64.com)
    - Windows
        - tasklist /v -> displays process information
        - ipconfig /all -> shows NIC information (ip and mac)
        - netstat /anop -> displays connection information (foreign ip and port, state, PID)
    - Linux
        - ps -elfwwH | top | htop -> displays process information (PID and Parent PID) # items in [] are kernel level tasks
        - ifconfig -a | ip a(ddress) -> shows NIC information (eth# is legacy names for interfaces, en(s|o)# |wl# |ww#)
        - netstat -auntp | ss -auntp -> displays connection information
        - iptables -L -n -v [nat|mangle]-> display firewall information about the system
    - Nmap
        - Commonly used to scan for open ports
        - Default scan options
            - Stealth -> Sends with syn flag set; sends rst after recieving an ack
            - TCP Connect -> Completes a full handshake then immediately closes
            - XMAS -> Sends with Fin/Psh/Urg flags set; a closed port will respond rst/ack
            - FIN -> Sends with fin flag set; closed sends rst flag; open will drop or reply with fin/ack
            - NULL -> sends with no flags set; closed will rst; open will drop

----

### Malware and Prevention
[Return to top](#top)

- Virus
    - requires user interaction to propogate
- Worms
    - Can self propogate
- Trojans
    - Malware disguided as a legitamate program
- Ransomware
    - Encrypts files in order to demand a ransom
- Spyware
    - Monitor user activity // monitor activity to serve adds
- Adware
    - Displays unwanted adds
- Rootkits
    - Hides malicious activity in the kernel/lower levels
    - Hard to ID and find
- Keyloggers
    - Record user keystrokes
- Logic Bomb
    - Maclicious actions triggered by a specific condition
- Wiper
    - Permanently destroys data
- Prevention
    - IDS/IPS
        - IDS -> Just detects
        - IPS -> Can detect and take actions to stop
        - Types
            - Rule-based -> IDs traffic based on pre-configured rules
            - Behavior-based (heuristic) -> IDs traffic based on traffic behavior
        - Deployment modes
            - In-line -> Can slow traffic; Reads traffic as it comes in
            - Out of line (TAP) -> Creates copies and sends to the IDS/IPS system to scan
    - Firewalls
        - External barrier to a network
        - Most operate on the network layer and focus on IP:Port
        - Work on simple Block/Allow basis
        - Two Types:
            - Stateless: just IP/Port
            - Stateful: Can examine by connection state
        - NGFW
            - Deep Packet Inspection
            - Application Awareness
            - Break and Inspect (can decrypt to check for sensitive data)
            - Integration with threat intel feeds
    - DMZ
        - Seperate Public Facing servers from internal workstations
        - WAN -> Edge router -> Firewall1 -> Server Cluster -> Firewall2 -> Internal Network
    - Encryption
        - Symmetric
            - 1 Key (password) to lock and unlock
            - Protects Data at rest
        - Asymmetric
            - 2 Keys to lock unlock
            - All parties get their own Public and Private Key
            - Protects Data in motion
[Return to top](#top)
