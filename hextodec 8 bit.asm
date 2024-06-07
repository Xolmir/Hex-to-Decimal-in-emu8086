org 100h

main:
    xor ax, ax      ; AX = 0
    xor bx, bx      ; BX = 0
    xor cx, cx      ; CX = 0
    xor dx, dx      ; DX = 0
    mov ax, 0FFFFh  ; AX = 0FFFF hexadecimal sayi (16 bit en buyuk sayi)
    mov bx, 10000   ; BX = 10000 decimal sayi
    mov cx, 1       ; CX = 1
    call testing    ; testing adli labeli cagir

testing:         
             
    cmp bx, 0       ; Eger ki CX == 0 ise
    jz end_program  ; Eger ki ZF == 1 ise end_program etiketine atla      
             
    cmp cx, 0       ; Eger ki CX == 0 ise                            
    je yazdir       ; Eger ki ZF == 1 ise yazdir etiketine atla 
            
    cmp ax, bx      ; Eger ki CX == 0 ise                            
    jb hex_hesapla  ; Eger ki AX < BX ise hex_hesapla etiketine atla 
           
           
yazdir:

    mov cx, 0       ; CX = 0
    mov dx, 0       ; DX = 0
    div bx          ; AX / BX = (AL = Sonuc, DL = Kalan)
    
    add al, 30h     ; AL + 30h
    mov ah, 0Eh     ; AH = 0E hex decimal sayi
    int 10h         ; Bios Kesintisi Video Servisi
    
    mov ax, dx      ; AX = DX     
           
hex_hesapla:

    push ax         ; AX'i stacke at
    mov dx, 0       ; DX = 0
    mov ax, bx      ; AX = BX
    div ondegeri    ; AX / ondegeri(10)
    mov bx, ax      ; BX = AX
    pop ax          ; AX'i stackten cek
    
    jmp testing     ; testing adli labele atla
    
end_program:
    ret             ; geri don
                   
    
ondegeri dw 10      ; Double Word turunde degisken olustur ve 10 decimal degerini ver
           
ret