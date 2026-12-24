bits 16
org 0x7E00

stage2:

    mov ah, 0x0E
    mov al, 'A'
    int 0x10

.halt:
    jmp .halt

times 1024-($-$$) db 0