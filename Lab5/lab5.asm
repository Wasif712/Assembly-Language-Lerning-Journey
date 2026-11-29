; Hum pehle small numbers add karenge, is liye 8-bit AL register kaafi hai. AL 0 se 255 tak unsigned values hold kar sakta hai.

.model small
.stack 100h

; ADD instruction aur memory operands
; Memory operand ka matlab hai aisi value jo register ke bajaye memory variable mein stored ho.
; .data = Data Segment Start, num1 = First Variable, db = Define Byte, 5 = First Number, num2 = Second Variable, 3 = Second Number, sum = Result Variable, ? = Initially uninitialized value
,data
; 8086 ke ADD instruction mein dono operands memory locations nahi ho sakte. Ek operand register ho sakta hai aur doosra memory ya immediate value. Textbook bhi is restriction ko explain karti hai.
num1 db 5 ; memory mein 5 store.
num2 db 3 ; memory mein 3 store.
; Reserves one byte of memory for SUM without giving it an initial value.
; SUM ke liye aik byte memory reserve hoti hai, lekin abhi koi starting value nahi di gayi. Addition ke baad hum ismein result store karenge.
; Important: Direct memory-to-memory addition allowed nahi
; Yeh instruction illegal hai: ADD NUM1, NUM2
sum db ? ; result ke liye one byte reserve.

.code
main proc

MOV AX, @DATA ; @DATA data segment ka address represent karta hai.
MOV DS, AX    ; Pehli instruction address AX mein load karti hai. Doosri instruction AX ka address DS mein copy karti hai.
; Ab program apne data variables ko DS ke through access kar sakta hai.

MOV AL, NUM1 ; NUM1 ki value 5 AL register mein copy hogi. After MOV AL, NUM1 --> AL = 5
ADD AL, NUM2 ; Ab NUM2 ki value 3, AL mein add hogi.
; After ADD AL, NUM2 --> AL = 8

MOV SUM, AL ; Ab AL ki value SUM variable mein copy ho jayegi.
; After MOV SUM, AL --> SUM = 8

; Result display ke liye ASCII conversion
; Ab AL mein ASCII code 38H hai, jo character 8 represent karta hai.
ADD AL, 30H ; ASCII code 30H se add karna hai taake character 8 display ho.
MOV DL, AL  ; ASCII character DL mein copy.
MOV AH, 02H ; DOS character-output function select.
INT 21H     ; character screen par display.

mov ah, 4ch
int 21h

main endp
end main

; Expected output is 8
; NUM1 = 5, NUM2 = 3, SUM = 8

; Important limitation of this first program: It displays a correct result only when the sum is a single decimal digit (0–9). For example, 5 + 3 = 8 works. If the sum is 12, adding 30H to the whole value will not display the two decimal digits correctly. We will cover multi-digit number display separately.