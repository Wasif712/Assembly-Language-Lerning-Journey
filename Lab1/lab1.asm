; .MODEL SMALL is an assembler directive that tells the assembler to use the Small memory model.
; Iska matlab assembler ko batana hai ke program Small Memory Model use karega. Is model mein aam tor par code segment aur data segment ke liye aik aik segment hota hai, aur har segment ka maximum size 64 KB hota hai.
; . se shuru hone wali statements assembler directives hoti hain.
; Yeh CPU ki normal executable instructions nahi hotin.
; Assembler in directives ko program ki organization samajhne ke liye use karta hai.
.MODEL SMALL

; .STACK defines the stack segment and reserves the specified amount of memory for stack operations.
; Stack temporary data aur return addresses rakhne ke liye memory area hota hai. Is line mein stack ke liye 100H bytes reserve kiye gaye hain.
; Hexadecimal calculation: 100H = 256_{10}
; Yani 256 bytes stack space.
; Important: Stack ko manage karne mein SS (Stack Segment) aur SP (Stack Pointer) registers ka role hota hai. Is lab ke character-display code mein hum manually SS ya SP use nahi kar rahe.
.STACK 100H

; .CODE indicates the beginning of the code segment.
; Iske baad program ki executable instructions aur procedures likhe jate hain.
.CODE

; MAIN = procedure ka naam.
; PROC = procedure start karne wali assembler directive.
; It marks the beginning of a procedure named MAIN.
; Yahan hum MAIN naam ka procedure start kar rahe hain. Program ka main code is procedure ke andar hai.
MAIN PROC

; MOV copies data from a source operand to a destination operand.
; MOV = instruction / operation. AH = destination register. 2 = source value.
; Yani AH register mein value 02H load ho rahi hai.
; Lekin AH mein 2 kyun?
; DOS interrupt INT 21H mein AH register function number select karne ke liye use hota hai.
; AH value  DOS function
; 02H	    Display one character
; 01H	    Read one character from keyboard with echo
; 09H	    Display a string
; 4CH	    Terminate program
; Is lab mein AH = 02H ka matlab hai: DOS ko batana ke aik character display karna hai.
MOV AH, 2

; MOV = copy instruction.
; DL = destination register.
; '*' = source character.
; Yani DL register mein asterisk * character ka ASCII code load hota hai.
; DL mein character kyun rakhte hain?
; DOS function 02H character ko DL register se receive karta hai.
; AH = 02H → kaunsa function perform karna hai?
; DL = '*' → kaunsa character display karna hai?
MOV DL, '*'

; INT 21H invokes the DOS interrupt service routine to perform the function specified in the appropriate registers.
; Is instruction se DOS ko request bheji jati hai. DOS AH mein function number check karta hai. Kyun ke AH = 02H hai, DOS DL mein mojood character screen par display karta hai.
INT 21H

; Yeh instruction DOS ko batati hai ke program terminate karna hai.
; - AH = function number register.
; - 4CH = DOS program termination function.
MOV AH, 4CH

; Ab DOS function 4CH execute hota hai aur program terminate ho jata hai. Control DOS ko wapas mil jata hai.
; Important difference:
; - AH = 02H → character display.
; - AH = 4CH → program terminate.
INT 21H

; ENDP ka matlab End Procedure hai. Yeh MAIN PROC ke procedure ko close karta hai.
MAIN ENDP

; Yeh assembler ko batata hai ke source program ka end hai aur MAIN program ka entry point hai.
END MAIN


; Lab 01 ke liye zaroori knowledge
; Register CPU ke andar maujood chhoti, high-speed storage location hoti hai. CPU in registers ko data, addresses aur temporary values store karne ke liye use karta hai.
; 8086 processor 16-bit registers use karta hai. Kuch registers ko 8-bit parts mein divide bhi kiya ja sakta hai.
; AX and DX registers

; AX — Accumulator Register
; AH = 8 bits — High
; AL = 8 bits — Low
; AH + AL = AX (16 bits)

; DX — Data Register
; DH = 8 bits — High
; DL = 8 bits — Low
; DH + DL = DX (16 bits)

; Register	Lab 01 mein kaam
; AH	DOS function number select karta hai
; AL	AX ka lower 8-bit part; is lab mein directly use nahi hota
; DL	Display hone wala character hold karta hai
; DH	DX ka upper 8-bit part; is lab mein use nahi hota
; AX	AH aur AL mil kar bante hain
; DX	DH aur DL mil kar bante hain
; Example: Agar DX = 2A41H ho, to DH = 2AH aur DL = 41H hoga. ASCII 41H capital letter A hai.

; Aur registers ka basic introduction
; Register	Full name / purpose
; AX	Accumulator
; BX	Base Register
; CX	Count Register
; DX	Data Register
; CS	Code Segment
; DS	Data Segment
; SS	Stack Segment
; ES	Extra Segment
; SP	Stack Pointer
; BP	Base Pointer
; SI	Source Index
; DI	Destination Index
; IP	Instruction Pointer
; FLAGS	Processor status/control flags
; Is lab mein direct focus AH aur DL par hai. Baqi registers ko hum relevant labs mein detail se use karenge.

ASCII table — character ka number kaise banta hai?
ASCII = American Standard Code for Information Interchange

English definition: ASCII is a character encoding standard that assigns numeric codes to letters, digits, symbols, and control characters.

Roman Urdu: Computer character ko directly insani language ki tarah store nahi karta. Har character ka aik numeric code hota hai. ASCII us character ka code define karta hai.

Tumhari Lab 01 mein * display ho raha hai.
; Character	Decimal	Hexadecimal
; Space     32	    20H
; !	        33	    21H
; "	        34	    22H
; #	        35	    23H
; $	        36	    24H
; %	        37	    25H
; &	        38	    26H
; '	        39	    27H
; (	        40	    28H
; )	        41	    29H
; *	        42	    2AH
; +	        43	    2BH
; -	        45	    2DH
; 0	        48	    30H
; 1	        49	    31H
; 2	        50	    32H
; 3	        51	    33H
; 4	        52	    34H
; 5	        53	    35H
; 6	        54	    36H
; 7	        55	    37H
; 8	        56	    38H
; 9	        57	    39H
; A	        65	    41H
; B	        66	    42H
; Z	        90	    5AH
; a	        97	    61H
; b	        98	    62H
; z	        122	    7AH

; Lab 01 ka important ASCII fact
; 2AH = 42 = *
; MOV DL, '*' likhne par assembler character * ka ASCII code DL mein load karta hai.
; Aik zaroori baat: ASCII code hexadecimal mein likhte waqt Assembly mein 2AH likh sakte ho. Agar number 2AH ki tarah A–F par end ho, to H suffix hexadecimal show karta hai.