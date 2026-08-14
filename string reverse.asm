.model small                                                             .model small
.stack 100h
.data
msg1 db 'Enter string: $'
msg2 db 13,10,'Reversed string: $'
str  db 100,?,100 dup(?)

.code
main proc
    mov ax,@data
    mov ds,ax

    ; Input
    lea dx,msg1
    mov ah,09h
    int 21h

    lea dx,str
    mov ah,0Ah
    int 21h

    ; Output message
    lea dx,msg2
    mov ah,09h
    int 21h

    ; Print from last character
    mov cl,[str+1]
    mov ch,0

    lea si,str+2
    add si,cx
    dec si

rev_loop:
    mov dl,[si]
    mov ah,02h
    int 21h
    dec si
    loop rev_loop

    mov ah,4Ch
    int 21h
main endp
end main