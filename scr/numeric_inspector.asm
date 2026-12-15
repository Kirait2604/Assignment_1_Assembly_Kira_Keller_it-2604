section .data
    ; declared variables with explicit sizes
    byte_value    db  0x2A                  ; 1 byte
    word_value    dw  0x1234                ; 2 bytes
    dword_value   dd  0x12345678            ; 4 bytes
    qword_value   dq  0x1122334455667788    ; 8 bytes

    first_number  dq  125                   ; 8 bytes
    second_number dq  8                     ; 8 bytes
    signed_number dq  -37                   ; 8 bytes, stored as two complement

    MULTIPLIER    equ 3                     ; Constant

section .bss
    ; stored loaded values
    saved_byte    resq 1
    saved_word    resq 1
    saved_dword   resq 1
    saved_qword   resq 1
    saved_first   resq 1
    saved_second  resq 1

    ; arithmetic results
    add_result    resq 1                    ; 133
    sub_result    resq 1                    ; 117
    mul_result    resq 1                    ; 1000
    div_quotient  resq 1                    ; 15
    div_remainder resq 1                    ; 5
    signed_sum    resq 1                    ; -29

section .text
    global main     ; program srarts at main 

main:
    mov rbp, rsp; for correct debugging
    ; Part B, Task 1: Load values into registers
    movzx rax, byte [byte_value]            ; Zero-extend byte to 64-bit RAX
    movzx rbx, word [word_value]            ; Zero-extend word to 64-bit RBX
    mov   ecx, dword [dword_value]          ; Load dword into ECX
    mov   rdx, qword [qword_value]          ; Load qword into RDX
    mov   r8,  qword [first_number]         ; Load first_number (125)
    mov   r9,  qword [second_number]        ; Load second_number (8)

    ; Part B, Task 2: Store loaded values into .bss
    mov   qword [saved_byte],   rax
    mov   qword [saved_word],   rbx
    mov   qword [saved_dword],  rcx
    mov   qword [saved_qword],  rdx
    mov   qword [saved_first],  r8
    mov   qword [saved_second], r9

    ; Part C: Arithmetic operations
    ; 125 + 8 = 133
    mov   rax, qword [first_number]   ; rax = 125
    add   rax, qword [second_number]  ; rax = rax + 8
    mov   qword [add_result], rax     ; save the result in memory

    ; 125 - 8 = 117
    mov   rax, qword [first_number]
    sub   rax, qword [second_number]  ; rax = rax - 8
    mov   qword [sub_result], rax

    ; 125 * 8 = 1000
    mov   rax, qword [first_number]
    imul  rax, qword [second_number]  ; rax = rax * 8
    mov   qword [mul_result], rax

    ; 125 / 8 -> quotient 15, remainder 5
    mov   rax, qword [first_number]   ; number ti divide goes in rax 
    xor   rdx, rdx               ; rdx must be 0 before div
    mov   rbx, qword [second_number]   ; number to divide by
    div   rbx       ; rax = 15, rdx = 5
    mov   qword [div_quotient],  rax
    mov   qword [div_remainder], rdx

    ; -37 + 8 = -29
    mov   rax, qword [signed_number]
    add   rax, qword [second_number]
    mov   qword [signed_sum], rax

    xor   eax, eax
    ret
