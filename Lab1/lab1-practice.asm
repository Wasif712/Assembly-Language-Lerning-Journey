.model small
.stack 100h
.code

main proc

mov ah, 2

mov dl, 'A'
int 21h

mov dl, 'L'
int 21h

mov dl, 'I'
int 21h

mov ah, 4ch
int 21h

main endp
end main

; Yahan AH = 02H aik baar set kiya hai aur har character ke liye DL change karke INT 21H call kiya hai. Yeh Lab 01 ke concept ka extension hai. Long strings display karne ka zyada convenient method hum Lab 04 mein detail se seekhenge.


