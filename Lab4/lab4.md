# COAL Lab 04 — String Display Using MASM
Lab 04 mein hum aik character ki bajaye poori string (multiple characters) screen par display karna seekhenge.
Test the following code for STRING display. Replace the given string by your NAME and check the output.


# DB aur DW ka difference
Directive	Full form	   Purpose
DB	        Define Byte	   8-bit data define karta hai
DW	        Define Word	   16-bit data define karta hai

Example:
A DB 10
B DW 1000

- A ke liye 1 byte reserve hoga.
- B ke liye 2 bytes reserve honge.
Exam point: DB aur DW assembler directives hain, CPU instructions nahi.


# $ ka kya kaam hai?
STRING_1 DB 'Assembly Language$'

String ke end mein $ lagaya gaya hai.
definition: The dollar sign ($) is used as a string terminator by DOS function 09H.
Roman Urdu: DOS function 09H ko pata hona chahiye ke string kahan khatam hoti hai. Is liye string ke end par $ lagate hain. DOS characters display karta rehta hai jab tak $ nahi milta.

Important: $ string ka ending marker hai; DOS function 09H usay normal string character ki tarah display nahi karta.
Agar tum yeh likho: MESSAGE DB 'Hello$World$'
To function 09H pehle $ par ruk jayega aur sirf Hello display karega.


## Why do we initialize DS?
Answer: We initialize DS to make the program's data segment address available through the DS register so that variables and strings can be accessed correctly.
Important: 8086 mein aam tor par segment register ko immediate value se directly load nahi karte. Is liye pehle address AX mein load kiya jata hai, phir MOV DS, AX se DS initialize hota hai.


## LEA = Load Effective Address
English definition: LEA loads the effective address (offset) of a memory operand into a register.
Roman Urdu: Yeh instruction string ka address DX register mein load karti hai, string ke actual characters nahi.
Example:
STRING_1 DB 'Assembly Language$'
LEA DX, STRING_1

Iska matlab:
- STRING_1 memory mein string ka starting location hai.
- LEA us location ka offset address nikalti hai.
- DX register mein woh offset load hota hai.
LEA aur MOV ka difference
Instruction	        Kya load karti hai?
LEA DX, STRING_1	String ka address
MOV DL, 'A'	        Character A ki value
MOV AX, @DATA	    Data segment address
Important: LEA DX, STRING_1 string ko print nahi karti. Yeh sirf uska address DX mein deti hai. Display karne ka kaam baad mein INT 21H function 09H karta hai.


## DOS function 09H ke rules:
Register	Required value
AH	        09H
DS	        String ka segment
DX	        String ka offset


## Important DOS interrupt functions — Lab 01 to Lab 04 revision
AH value	Function	                    Required register
01H	        Input one character with echo	Result in AL
02H	        Display one character	        DL
09H	        Display a string	            DS:DX
4CH	        Terminate program	            AH
Yeh table first four labs ke liye bohat important hai.

## Rules:
1. String ko single quotes mein likho.
2. String ke end par $ lagao.
3. Variable ka naam consistent rakho.
4. LEA DX, STRING_1 mein wohi variable name use karo jo .DATA section mein define kiya hai.

## ASCII table — Lab 04 ke relevant characters
String memory mein characters ke ASCII codes ki form mein store hoti hai.
Example: CAT
Character	Decimal ASCII	Hex ASCII
C	        67	            43H
A	        65	            41H
T	        84	            54H
$	        36	            24H
Space	    32	            20H
MESSAGE DB 'CAT$'
Conceptually memory mein:
C = 43H
A = 41H
T = 54H
$ = 24H
Har character aik byte occupy karta hai. $ string terminator hai.

# Important ASCII facts:
- A = 41H
- Z = 5AH
- a = 61H
- z = 7AH
- 0 = 30H
- 9 = 39H
- Space = 20H
- $ = 24H

## Common mistakes aur debugging
Mistake	                    Problem
MOV AX, @DATA miss karna	DS initialize nahi hoga
MOV DS, AX miss karna	    Data segment correct set nahi hoga
LEA DX, STRING_1 miss karna	String ka offset DX mein load nahi hoga
MOV AH, 9 ki jagah 2 likhna	Function single-character output select karega
$ miss karna	            DOS ko string ka end nahi milega
Variable name mismatch	    Assembler error aa sakta hai
INT 21H miss karna	        DOS service call nahi hogi
MOV AH, 4CH miss karna	    Program proper termination nahi karega


# University viva questions

Q1. What is a string?

A string is a sequence of characters stored in consecutive memory locations.

Q2. What is the purpose of DB?

DB (Define Byte) is an assembler directive used to define byte-sized data in memory.

Q3. What is the purpose of the $ sign?

It is used as a string terminator by DOS function 09H.

Q4. What is the purpose of DS?

DS (Data Segment) holds the base address of the program's data segment.

Q5. Why do we use MOV AX, @DATA?

It loads the address of the data segment into AX.

Q6. Why do we use MOV DS, AX?

It initializes DS with the data segment address.

Q7. What is LEA?

LEA stands for Load Effective Address. It loads the effective address of a memory operand into a register.

Q8. What is the purpose of LEA DX, STRING_1?

It loads the offset address of STRING_1 into DX.

Q9. Which DOS function displays a string?

DOS function 09H.

Q10. Which registers are used by function 09H?

DS:DX — DS contains the segment and DX contains the offset of the string.

Q11. What is the difference between DB and DW?

DB defines byte-sized data (8 bits), while DW defines word-sized data (16 bits).

Q12. What happens if $ is missing?

DOS function 09H may continue reading memory beyond the intended string until it encounters a $, potentially displaying unwanted characters.

Q13. What is the difference between function 02H and 09H?

Function 02H displays one character from DL, while function 09H displays a string addressed by DS:DX until $.

# Lab 04 — MCQ test
Ab apna test attempt karo. Submit karne ke baad correct answers aur explanations milengi.
Lab 04 MCQ Test
0/10 answered

1. Which directive is used to define a byte variable or string?

A. DW

B. DB

C. PROC

D. END




2. Which DOS function displays a string?

A. 01H

B. 02H

C. 09H

D. 4CH




3. Which register contains the string's offset address?

A. AX

B. BX

C. DX

D. CX




4. What is the purpose of the $ sign?

A. Start a procedure

B. String terminator for DOS function 09H

C. Initialize DS

D. Terminate the program




5. What does LEA stand for?

A. Load Effective Address

B. Load External Array

C. Logical Effective Addition

D. Low Effective Address




6. Why is MOV AX, @DATA used?

A. To display a string

B. To load the data segment address into AX

C. To terminate the program

D. To clear DX




7. What does MOV DS, AX do?

A. Copies AX into DS

B. Copies DS into AX

C. Displays AX

D. Clears the data segment




8. How many bits does DB reserve for one data item?

A. 4 bits

B. 8 bits

C. 16 bits

D. 32 bits




9. What is the hexadecimal ASCII code of $?

A. 20H

B. 24H

C. 41H

D. 30H




10. Which register pair identifies the string location for DOS function 09H?

A. CS:IP

B. SS:SP

C. DS:DX

D. ES:DI



# Submit MCQs
1. Practical task — apna naam print karo
Ab tumhara practical task hai ke Lab 04 ka complete program khud likho.

Requirements:
1. .MODEL SMALL use karo.
2. .STACK 100H define karo.
3. .DATA mein MY_NAME naam ka variable banao.
4. Usmein apna naam $ ke saath store karo.
5. MOV AX, @DATA aur MOV DS, AX se DS initialize karo.
6. LEA DX, MY_NAME use karo.
7. AH = 09H se string display karo.
8. AH = 4CH se program terminate karo.











