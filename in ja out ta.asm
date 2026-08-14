.model small
.stack 100H
.data
  msg1 db "Enter a numder:$"  
  msg2 db 13,10,"output:$"
 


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
         mov bl, al 
         
        ;Display 
                
        lea dx, msg2
        mov ah,09h
        int 21H
        
        
       
        ;output
        mov dl,bl   
        mov ah,02h
        int 21H 
        
    
           
          main endp
   end main