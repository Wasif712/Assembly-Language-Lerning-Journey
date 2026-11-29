# COAL Lab 05 — Addition of Two Operands
Lab 05 mein hum Assembly Language mein do numbers add karna, result memory mein store karna aur screen par display karna seekhenge.
Tumhari original Lab 05 sheet ka objective
Tumhari uploaded Lab 05 sheet mein do objectives hain:
Objective 1: Add two operands (memory location), store result in third memory location and display.
Objective 2: Add two operands (take input) and display result.


# DD instruction
Definition: The ADD instruction performs addition of two operands and stores the result in the destination operand.
ADD instruction do values ko plus karti hai. Jo answer aata hai woh first operand yani destination mein store hota hai.
Syntax : ADD destination, source
- Destination = jahan result store hoga.
- Source = jis value ko add karna hai.
Example:
MOV AL, 5
ADD AL, 3

Step by step:
Step	Instruction	   AL ki value
1	    MOV AL, 5	   5
2	    ADD AL, 3	   8
Final result: 5+3 = 8
AL = 8
Important: ADD AL, 3 mein AL destination hai. Result AL mein hi store hota hai.

## ADD ke kuch aur examples
ADD AX, BX
AX = AX + BX

ADD AL, BL
AL = AL + BL

ADD AX, 5
AX = AX + 5


## 8086 mein arithmetic operations ke liye general-purpose registers use hote hain.
Register	Size	  Common role
AX	        16-bit	  Accumulator; arithmetic operations
BX	        16-bit	  Base register; data handling
CX	        16-bit	  Counter
DX	        16-bit	  Data register
Har 16-bit register ko do 8-bit parts mein divide kiya ja sakta hai.


# Computer ka numeric value 8 aur ASCII character '8' alag representations hain:
Meaning	             Decimal	Hex
Numeric value 8	     8	        08H
ASCII character '8'	 56	        38H
Is liye: 08H+30H=38H
Ab AL mein ASCII code 38H hai, jo character 8 represent karta hai.

## ADD vs SUB
ADD AL, BL
AL = AL + BL

SUB AL, BL
AL = AL − BL

## INC vs DEC
INC AL
AL mein 1 add hota hai.

DEC AL
AL mein se 1 subtract hota hai.

Textbook ke Chapter 4 mein ADD, SUB, INC, aur DEC ko arithmetic instructions ke taur par discuss kiya gaya hai


# University viva — Lab 05
Q1. What is the purpose of ADD instruction?
The ADD instruction adds two operands and stores the result in the destination operand.

Q2. What is the syntax of ADD?
ADD destination, source

Q3. What does ADD AL, BL do?
It adds the contents of BL to AL and stores the result in AL.

Q4. What is a memory operand?
A memory operand is a value stored in a memory location or variable.

Q5. Why can't we write ADD NUM1, NUM2 directly?
Because the 8086 ADD instruction does not allow both operands to be memory locations.

Q6. What is the purpose of DB?
DB stands for Define Byte. It reserves and initializes byte-sized data in memory.

Q7. What does SUM DB ? mean?
It reserves one byte for SUM without assigning an initial value.

Q8. Why do we use MOV AL, NUM1?
It copies the value stored in NUM1 into the AL register.

Q9. What is the purpose of MOV SUM, AL?
It copies the addition result from AL into the SUM memory variable.

Q10. What is the difference between ASCII and numeric value?
A numeric value represents a number used in arithmetic, whereas an ASCII code represents a character. For example, numeric 5 is 05H, while character '5' is 35H.

Q11. Why do we subtract 30H from an input digit?
To convert the ASCII code of a decimal digit into its numeric value.

Q12. Why do we add 30H before displaying a numeric digit?
To convert the numeric value into its corresponding ASCII digit character.

Q13. What is the Carry Flag?
The Carry Flag indicates a carry out of the most significant bit in an arithmetic operation.

Q14. What is the Zero Flag?
The Zero Flag is set when the result of an operation is zero.

Q15. What is the difference between CF and OF?
CF indicates unsigned carry, whereas OF indicates signed arithmetic overflow.


# Lab 05 — MCQ test

1. Which instruction performs addition?

A. MOV

B. SUB

C. ADD

D. CMP


2. What is the destination in ADD AL, BL?

A. BL

B. AL

C. AX

D. DL


3. Which directive defines a byte?

A. DW

B. DB

C. PROC

D. END


4. Which declaration reserves an uninitialized byte?

A. SUM DB ?

B. SUM DW 5

C. SUM PROC

D. SUM EQU 5


5. Which instruction is illegal for 8086 memory-to-memory addition?

A. ADD AL, BL

B. ADD AL, NUM1

C. ADD NUM1, NUM2

D. ADD AX, 5


6. What is the hexadecimal ASCII code of digit '5'?

A. 05H

B. 35H

C. 50H

D. 30H


7. What should be subtracted from an ASCII digit to get its numeric value?

A. 20H

B. 40H

C. 30H

D. 10H


8. Which register holds the first input number in our second program?

A. AH

B. BL

C. DL

D. DH


9. Which flag indicates an unsigned carry?

A. ZF

B. SF

C. OF

D. CF


10. Which flag indicates a zero result?

A. ZF

B. CF

C. OF

D. DF


# Practical tasks — tumhari practice
## Task 1 — Memory operands

Aisa complete program likho jo:
- NUM1 mein 4 store kare.
- NUM2 mein 3 store kare.
- Dono ko ADD kare.
- Result SUM mein store kare.
- Result screen par display kare.
Expected result: 4+3=7

## Task 2 — Keyboard input

Aisa program likho jo keyboard se do single-digit numbers input le, unko add kare aur result display kare. Is task ke liye aise digits choose karna jinka sum 9 ya us se kam ho.
Example: 3 + 4 = 7.

## Task 3 — Register practice

In instructions ka final result batao:
MOV AL, 10
MOV BL, 5
ADD AL, BL
SUB AL, 3
AL ki final value kya hogi?








