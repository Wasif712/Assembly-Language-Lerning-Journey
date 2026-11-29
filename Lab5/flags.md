# ADD instruction ke FLAGS par effects
Yeh concept university viva aur MCQs dono ke liye important hai.
8086 mein arithmetic operation ke baad FLAGS register ke kuch bits update ho sakte hain.
Example:
MOV AL, 5
ADD AL, 3
Result: 5+3=8


# Important flags:
Flag	Meaning	Is example mein
CF	    Carry Flag	0
ZF	    Zero Flag	0
SF	    Sign Flag	0
OF	    Overflow Flag	0
PF	    Parity Flag	0
Yeh values 8-bit result 08H ke liye hain.


# CF — Carry Flag
English: Carry Flag is set when an arithmetic operation produces a carry out of the most significant bit.
Jab addition mein register ki capacity se bahar carry nikalti hai, CF set ho jata hai.
Example:
MOV AL, 255
ADD AL, 1
8-bit result: 255 + 1 = 256
AL sirf 8 bits rakhta hai, is liye AL mein 00H aayega aur CF = 1 hoga.

# ZF — Zero Flag
English: Zero Flag is set when the result of an operation is zero.
Agar operation ka result zero ho to ZF = 1 hota hai.
Example:
MOV AL, 5
SUB AL, 5
Result = 0, so ZF = 1.

# SF — Sign Flag
English: Sign Flag indicates the sign of the result by copying its most significant bit.
Result ka sab se left bit 1 ho to SF = 1 hota hai. 0 ho to SF = 0.

# OF — Overflow Flag
English: Overflow Flag indicates signed arithmetic overflow.
Jab signed number ka answer destination register ki signed range se bahar chala jaye to OF set hota hai.

## CF aur OF same nahi hain:
- CF unsigned arithmetic carry ko indicate karta hai.
- OF signed arithmetic overflow ko indicate karta hai.

## Important difference — Memory addition vs Register addition
Memory operand	                                    Register operand
Value memory variable mein hoti hai	                Value CPU register mein hoti hai
Example: NUM1 DB 5	                                Example: MOV AL, 5
MOV AL, NUM1 se memory value register mein aati hai	Register directly arithmetic operation mein use hota hai
Example: ADD AL, NUM2	                            Example: ADD AL, BL
Textbook rule: ADD mein memory-to-memory direct addition allowed nahi. Ek operand register mein hona chahiye.























