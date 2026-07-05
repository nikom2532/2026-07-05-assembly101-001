; nasm -f elf64 loop.asm && ld loop.o -o loop &&./loop

section.data
    digit db '0', 0xA
    len equ 2

section.text
    global _start

_start:
    mov rbx, 1 ; counter เริ่มที่ 1

loop_start:
    cmp rbx, 6 ; ถ้า rbx == 6 ให้ออก
    je exit

    ; แปลงเลขเป็น ASCII: 1 -> '1'
    mov rax, rbx
    add rax, '0'
    mov [digit], al

    ; write digit
    mov rax, 1
    mov rdi, 1
    mov rsi, digit
    mov rdx, len
    syscall

    inc rbx ; rbx++
    jmp loop_start ; วนกลับ

exit:
    mov rax, 60
    xor rdi, rdi
    syscall
