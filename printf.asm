; nasm -f elf64 printf.asm && gcc -no-pie printf.o -o printf &&./printf

section.data
    fmt db "Hello %s, year %d", 10, 0 ; 10=newline, 0=null terminator
    name db "Meta AI", 0

section.text
    extern printf
    global main

main:
    push rbp ; stack align

    mov rdi, fmt ; arg1: format string
    mov rsi, name ; arg2: char*
    mov rdx, 2026 ; arg3: int
    xor rax, rax ; rax = 0 เพราะไม่มี floating point args
    call printf

    pop rbp
    mov rax, 0 ; return 0
    ret
