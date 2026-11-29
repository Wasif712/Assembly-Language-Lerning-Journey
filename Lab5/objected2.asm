.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC
    
    ; Keyboard se input lena hai.
    MOV AH, 01H ; keyboard input function select karta hai. // Function 01H input digit ko screen par echo bhi karta hai.
    INT 21H     ; DOS ko call karta hai.
    ; Example: user 2 press karta hai. --> AL=32H

    ; User jo digit enter karega, uska ASCII code AL mein aayega.
    ; ASCII ko number mein convert karna:
    SUB AL, 30H ; 32H - 30H = 02H  --> Ab AL mein numeric value 2 hai.
    MOV BL, AL  ; First number save karna: BL=2
    ; Hum first number BL mein save kar rahe hain, kyun ke doosra input aane par AL ki value replace ho jayegi.

    ; Keyboard se second input lena hai.
    MOV AH, 01H ; keyboard input function select karta hai.
    INT 21H     ; DOS ko call karta hai.
    ; Example: user 3 press karta hai. --> AL = 33H

    ; Second input ko numeric banana:
    SUB AL, 30H ; 33H - 30H = 03H  --> Ab AL mein numeric value 3 hai.
    ADD AL, BL  ; ; Ab AL mein dono numbers ka sum hai. (2 + 3 = 5)

    ; Result ko ASCII mein convert karna:
    ADD AL, 30H ; 05H + 30H = 35H  --> Ab AL mein ASCII value 5 hai.
    MOV DL, AL  ; Result ko DL mein save karna hai, kyun ke DOS function 02H result ko DL se print karta hai.
    MOV AH, 02H ; DOS function 02H select karta hai, jo character ko print karta hai.
    INT 21H     ; DOS ko call karta hai.

    MOV AH, 4CH ; DOS function 4CH select karta hai, jo program ko terminate karta hai.
    INT 21H     ; DOS ko call karta hai.

MAIN ENDP
END MAIN

; Is program ki limitation
; Yeh beginner version sirf aise input ke liye hai jinka sum 0–9 ho. Example 2 + 3 = 5. Agar 7 + 8 = 15 ho, to output ke liye do decimal digits mein conversion aur display logic chahiye. Woh is program mein included nahi hai.