.model small 
.stack 100h
.code

main proc

mov ah, 2

mov dl, 'W'
int 21h

mov dl, 'A'
int 21h

mov dl, 'S'
int 21h

mov dl, 'I'
int 21h

mov dl, "F"
int 21h

mov ah, 4ch
int 21h

main endp
end main