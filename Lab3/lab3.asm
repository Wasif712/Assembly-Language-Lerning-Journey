.model small
.stack 100h
.code

main proc

; Program A — BELL
; Loads the DOS function number 02H into the AH register to select the character-output service.
; AH = 02H → Display one character.
mov ah, 2
; - MOV = copy instruction.
; - DL = destination register.
; - 07H = source value.
; Yani DL register mein hexadecimal value 07H load ho rahi hai.
; DL mein 07H kyun?
; Kyun ke 07H ASCII ka BEL control code hai.
mov dl, 07h
; Calls the DOS interrupt service to execute the function selected in AH.
; DOS interrupt call hota hai. DOS AH check karta hai, usmein 02H hai. Phir DL check karta hai, usmein 07H hai. Is liye DOS BEL control character ko output karta hai.
int 21h

; Program B — BACKSPACE
; Expected effect: Cursor aik position peeche move kar sakta hai. Sirf backspace code dene se har terminal par character erase hona guaranteed nahi.
MOV AH, 2
MOV DL, 08H
INT 21H

; Program C — TAB
; Expected effect: Cursor next horizontal tab stop par move karta hai.
MOV AH, 2
MOV DL, 09H
INT 21H

; Program D — LINE FEED
; Expected effect: Cursor next line par move karta hai.
MOV AH, 2
MOV DL, 0AH
INT 21H

; Program E — CARRIAGE RETURN
; Expected effect: Cursor current line ke beginning par move karta hai.
MOV AH, 2
MOV DL, 0DH
INT 21H

; CR + LF ka example
; Agar tumhein cursor ko next line ke start par le jana ho, to dono control codes use kar sakte ho:
; Pehle CR cursor ko current line ke start par lata hai. Phir LF cursor ko next line par le jata hai.
MOV AH, 2
MOV DL, 0DH
INT 21H
MOV DL, 0AH
INT 21H

mov ah, 4ch
int 21h

main endp
end main

; Assemble
; C:\masm>masm progname.asm;
; MASM source code ko object file mein convert karega.

; Link
; C:\masm>link progname;
; Linker executable file banayega.

; Execute
; C:\masm>progname
; Program run hoga. BEL code ke liye terminal beep de sakta hai.

; Exam point: MOV AH, 2 function select karta hai, jab ke MOV DL, 07H output code select karta hai.

; AH — High byte of AX
; - AX is a 16-bit general-purpose register.
; - AH is its upper 8-bit part.
; - DOS function number 02H AH mein load hota hai.
; DL — Low byte of DX
; - DX is a 16-bit general-purpose register.
; - DL is its lower 8-bit part.
; - ASCII character ya control code DL mein load hota hai.