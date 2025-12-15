global loader
extern kmain

MAGIC_NUMBER equ 0x1BADB002
FLAGS        equ 0x0
CHECKSUM     equ -(MAGIC_NUMBER + FLAGS)

section .text
align 4

; Multiboot header (must be early & aligned)
dd MAGIC_NUMBER
dd FLAGS
dd CHECKSUM

loader:
    mov esp, stack_top
    call kmain

.hang:
    jmp .hang

section .bss
align 16
stack_bottom:
    resb 16384        ; 16 KB stack
stack_top:
