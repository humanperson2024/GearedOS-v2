global efi_main ; tells the linker (thing that puts the files together) where the code to put with other code is
bits 64
default rel

section .data
currentstring:
    dw 'w','i','l','l','i','a','m',' ','d','o',' ','s','t','u','f','f',' ','h','e','r','e',0 ; now currentstring is a const containing 22 16 bit numbers

section .text
efi_main:
    sub rsp, 40 ; prepare for incoming function
    call print
    add rsp, 40 ; move pointer back up to get ready for new functions

    xor eax, eax
    hang: 
        hlt
        jmp hang

print:
    mov rcx, [rdx + 64]          ; sets 1st perameter to a pointer to the cmd line
    lea rdx, [rel currentstring] ; sends the 2nd perameter the address of the text 
    sub rsp, 40                  ; moves the stack pointer down 40 to get ready for new commands/functions
    call qword [rcx + 8]         ; goes to rcx + 8 reads the 8 bytes after it runs the code at the adress stored there then comes back
    add rsp, 40                  ; moves it back up to get ready for function after
    ret                          ; pray that it works

