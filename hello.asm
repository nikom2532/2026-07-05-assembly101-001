; nasm -f elf64 hello.asm && ld hello.o -o hello && ./hello

section .data
    msg db "Hello WSL2 x86_64!", 0xA  ; 0xA = newline
    len equ $ - msg                   ; คำนวณความยาว string

section .text
    global _start

_start:
    ; write(1, msg, len)
    mov rax, 1      ; syscall number: sys_write
    mov rdi, 1      ; arg1: fd = stdout
    mov rsi, msg    ; arg2: buf = pointer to msg
    mov rdx, len    ; arg3: count = length
    syscall         ; เรียก kernel

    ; exit
