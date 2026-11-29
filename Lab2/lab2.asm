; .MODEL SMALL is an assembler directive that selects the Small memory model for the program.
; Yeh assembler ko batata hai ke program Small memory model use karega. Is mein aam tor par aik code segment aur aik data segment hota hai. Yeh CPU instruction nahi, assembler directive hai.
.model small

; This directive reserves memory for the program's stack.
; Stack aik memory area hota hai jo temporary information aur return addresses store karne ke kaam aata hai. {100H = 256 bytes}. Yani 256 bytes stack memory reserve hoti hai.
.stack 100h

; Yeh code segment ka start batata hai. Iske baad executable instructions aur procedures likhe jate hain.
.code

; MAIN procedure ka naam hai.
; PROC procedure ko start karta hai.
; Yani hum MAIN naam ka procedure shuru kar rahe hain.
main proc

; DOS function 01H reads a single character from standard input, returns its ASCII code in the AL register, and echoes the character to the screen.
; Is code mein AH register ke andar 01H load hota hai. Jab INT 21H execute hota hai to DOS keyboard se aik character leta hai.
; Example: Tum A press karte ho.
; - Keyboard se A input hota hai.
; - DOS uska ASCII code 41H return karta hai.
; - ASCII code AL register mein store hota hai.
; - DOS input character ko screen par echo bhi karta hai.
; Exam point: Function 01H returns the input character in AL, not in DL.
mov ah, 1
; Is code mein AH register ke andar 01H load hota hai. Jab INT 21H execute hota hai to DOS keyboard se aik character leta hai.
int 21h

; Ab hum AH mein 02H load kar rahe hain.
; DOS function 02H ka kaam hai display a single character. Yani:
; - AH = 01H → keyboard se character input.
; - AH = 02H → screen par character output.
; Yahan hum input function se output function par switch kar rahe hain.
mov ah, 2
; This instruction copies the contents of the AL register into the DL register.
; Keyboard se jo character input hua tha, uska ASCII code AL mein mojood hai. Ab hum us value ko DL mein copy kar rahe hain taake DOS function 02H us character ko display kar sake.
; Example: Input character = A
; AL = 41H
; Instruction: MOV DL, AL
; Result: DL = 41H
; Ab DL mein A ka ASCII code mojood hai.
; Yaad rakho: MOV DL, AL value copy karta hai, AL ko delete ya empty nahi karta.
mov dl , al
; Ab AH = 02H hai aur DL = 41H hai.
; DOS function 02H DL mein mojood ASCII character ko display karta hai.
; Agar DL = 41H, output A hoga.
int 21h

; Program termination
; MOV AH, 4CH → DOS program termination function select karta hai.
; INT 21H → DOS ko call karta hai.
; DOS program terminate karke control operating system ko wapas de deta hai.
mov ah, 4ch
int 21h

; ENDP → MAIN procedure close karta hai.
main endp
; END MAIN → source program ka end aur entry point MAIN specify karta hai.
end main


; Keyboard input = A
; output = AA
; Important: DOS function 01H character input ke saath automatic echo bhi karta hai. Is liye typed character pehli baar khud display hota hai. Phir hamara program 02H se usay dobara display karta hai. Isi wajah se aam tor par A input karne par AA nazar aata hai.

