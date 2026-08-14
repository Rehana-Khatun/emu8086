.model small
.stack 100H
.data
  msg1 db "Enter a numder:$"  
  even db 13,10,"Even$"
  odd db 13,10,"Odd$"


.code 
   main proc
       mov ax,@data
        mov ds,ax
        
        lea dx, msg1
        mov ah,09h
        int 21H
        
        ;read input:
         mov ah, 01h
         int 21h
         sub al,'0' 
         
        ;test even or odd 
          TEST al,1
          jz EVEN1 
        
          
          lea dx, odd
          Jmp PRINT
          
        EVEN1:
           lea dx, even
           
        PRINT:
           mov ah ,09h
           int 21h
           
          main endp
   end main