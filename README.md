# Assignment_1_Assembly_Kira_Keller_it-2604
Assignment 1 - Numeric Data Inspector
Name: Kira Keller 
Group: it-2604
Course: Assembly Programming
A.
This is my first assignment in assembly. I wrote a small x86-64 program in NASM that works with numbers of different sizes. It declares them in memory, loads them into registers, saves them to other places in memory and does basic math with them. The program has no input or output, so I checked that it works by looking at the registers and memory in the SASM debugger.
What the program does:
- declares variables with db, dw, dd and dq, plus the constant MULTIPLIER
- loads the values into 64-bit registers with mov and movzx
- saves them into .bss variables
- does addition, subtraction, multiplication and division
- does one signed operation, -37 + 8
B.
I used SASM with the NASM assembler, 64-bit mode and Intel syntax. I worked on Windows 11.
The program has three sections. In .data I keep variables that already have values. In .bss I reserve empty memory for saved values and results. In .text there are the instructions. The program starts at the label main (global main makes it visible, and main: is where the code begins) and ends with xor eax, eax and ret.
Registers are small fast storage places inside the CPU, and the CPU does all calculations in them. Memory is bigger and slower and it keeps the variables. Because of this the data always goes memory - register - memory. One mov can't copy from memory to memory directly.
C.
- byte_value - db - 1 byte - 0x2A - 0010 1010
- word_value - dw - 2 bytes - 0x1234 - 0001 0010 0011 0100
- dword_value - dd - 4 bytes - 0x12345678
- qword_value - dq - 8 bytes - 0x1122334455667788
- first_number - dq - 8 bytes - 125 = 0x7D = 0111 1101
- second_number - dq - 8 bytes - 8 = 0x08 = 0000 1000
- signed_number - dq - 8 bytes - -37 = 0xFFFFFFFFFFFFFFDB
A variable takes place in memory and has an address. MULTIPLIER is a constant made with equ, it takes no memory because the assembler just puts the number 3 everywhere it is used.
Negative numbers are stored in two's complement. To get -37 I take 37 (0x25), flip all the bits and add 1, and in 64 bits it becomes 0xFFFFFFFFFFFFFFDB. signed_number is 8 bytes, so all the empty bits in front become ones. Four ones in a row is F in hex. That is why the number is 0xFFFFFFFFFFFFFFDB.
The CPU uses little-endian, so the smallest byte goes first in memory. For qword_value = 0x1122334455667788 the bytes in memory are 88 77 66 55 44 33 22 11.
D.
For loading I used movzx for the byte and the word, so they are extended with zeros to 64 bits. The dword is loaded into ecx, and writing to ecx also clears the upper half of rcx. The qword and both numbers are loaded with a normal mov. After that every register is saved to its own saved_ variable.
For math I used add, sub and imul in rax and saved each result in memory. For division I put 125 in rax, cleared rdx with xor rdx, rdx and put 8 in rbx. After div rbx the quotient is in rax and the remainder is in rdx. For the signed operation I took signed_number, added second_number and saved the result in signed_sum.
Operation - expected - actual
125 + 8 (add) - 133 - 133
125 - 8 (sub) - 117 - 117
125 * 8 (imul) - 1000 - 1000
125 / 8 (div) - quotient 15, remainder 5 - quotient 15, remainder 5
-37 + 8 (signed) - -29 - -29
Screenshots from SASM:
![results](docs/screenshots/results.png)
![memory](docs/screenshots/memory.png)
![registers](docs/screenshots/registers.png)
E. 
How to assemble and run
- open SASM and choose NASM, x86-64 mode and Intel syntax
- open the file src/numeric_inspector.asm
- build the program
- put a breakpoint on the last line xor eax, eax and start debugging
- in the GDB command line use x/6gd &add_result to see the results, x/6gx &saved_byte to see the saved values, and info registers to see the registers
Data representation questions
1. Binary uses only 0 and 1, decimal uses 0-9 and hexadecimal uses 0-9 and A-F. One hex digit is 4 bits, so hex is a short way to write binary.
2. 42 in binary is 101010 and in hex it is 0x2A.
3. A byte has 8 bits, a word 16, a doubleword 32 and a quadword 64.
4. Unsigned integers can only be zero or positive. Signed integers can also be negative, and the highest bit shows the sign.
5. To make a negative number in two's complement you flip all the bits of the positive number and add 1.
6. x86-64 stores the lowest byte at the lowest address, this is little-endian. For qword_value the order in memory is 88 77 66 55 44 33 22 11.
7. A register is inside the CPU and is very fast, but there are only a few. A memory location is in RAM, it has an address and there is much more of it, but it is slower.
8. movzx copies a smaller value into the bigger register and fills the upper bits with zeros, so the value stays the same.
9. mov copies data of the same size. movzx copies a smaller value into a bigger register with zero extension.
10. The instruction pointer (rip) holds the address of the next instruction. General-purpose registers hold the data and addresses that the instructions work with.
F. 
Reflection
In this assignment I learned how a program really works with data. Before I only used high-level languages where a variable just exists, but here I have to decide the size of every variable and move it by hand from memory to a register, do the operation and save the result back. I understood that registers are where the work happens, memory is where things are kept, and instructions are the steps that connect them.
The hardest parts for me were square brackets (value or address), the division with rdx and rax, and reading the bytes in the memory window because of little-endian. In a high-level language one line like c = a / b does everything, but in assembly it takes several lines and I need to prepare the registers myself. It was harder but now I see what the computer does under the hood.
