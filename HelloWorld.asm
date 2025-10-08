section .data
    hw db "Hello World!", 0x0a
    hw_len equ $ - hw

section .text

global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, hw
    mov rdx, hw_len
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall
