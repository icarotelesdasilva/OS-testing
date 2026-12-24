bits 16
org 0x7c00

_start:
    cli

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00

    mov [boot_drive], dl

    sti

    jmp disk

%include "boot/disk.asm"

boot_drive:
    db 0

times 510-($-$$) db 0
dw 0xAA55