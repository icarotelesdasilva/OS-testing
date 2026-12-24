bits 16

disk:
    xor ax, ax
    mov ds, ax
    mov es, ax

    mov ah, 0x02
    mov al, 2
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]

    mov bx, 0x7E00

    int 0x13
    jc disk_error

    jmp 0x0000:0x7E00

disk_error:
    mov ah, 0x0E
    mov al, 'E'
    int 0x10

.halt:
    cli
    hlt
    jmp .halt