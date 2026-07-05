; nasm -f elf64 guess.asm && ld guess.o -o guess && ./guess

section .data
    welcome     db "Guess number 1-10!", 10, 0
    welcome_len equ $ - welcome
    
    prompt      db "Your guess: ", 0
    prompt_len  equ $ - prompt
    
    too_high    db "Too high!", 10, 0
    high_len    equ $ - too_high
    
    too_low     db "Too low!", 10, 0
    low_len     equ $ - too_low
    
    correct     db "Correct! You win!", 10, 0
    correct_len equ $ - correct

section .bss
    input resb 4 ; buffer รับ input

section .text
    global _start

_start:
    ; แสดง welcome
    mov rax, 1
    mov rdi, 1
    mov rsi, welcome
    mov rdx, welcome_len
    syscall

    ; สุ่มเลข 1-10 ใช้ time syscall
    ; time(NULL) -> rax
    mov rax, 201         ; sys_time
    xor
