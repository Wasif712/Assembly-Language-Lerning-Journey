# AL register kya hai? AX, AH aur AL ko samjho
8086 ka AX aik 16-bit register hai. Isay do 8-bit parts mein divide kiya ja sakta hai: AX — 16 bits
- AH = 8 bits --> High byte
- AL = 8 bits --> Low byte
- AH + AL = AX

Example:
MOV AH, 1
INT 21H

Agar input A hai, to input ke baad:
- AL = 41H
- AH mein 01H tha; function call ke baad iski value ko input character samajh kar use nahi karna chahiye.
- AX ke lower byte AL mein input character ka ASCII code hai.
Important concept: AH aur AL aik hi AX register ke separate 8-bit parts hain. AH change karne se AL ka content automatically change nahi hota.


Lab 02 ke liye ASCII table
Is lab mein keyboard se different characters input ho sakte hain. Har character ka ASCII code hota hai.
Character	Decimal	  Hex
Space	    32	      20H
0	        48	      30H
1	        49	      31H
5	        53	      35H
9	        57	      39H
A	        65	      41H
B	        66	      42H
C	        67	      43H
W	        87	      57H
Z	        90	      5AH
a	        97	      61H
b	        98	      62H
z	        122	      7AH
*	        42	      2AH
@	        64	      40H
<!-- #	    35	      23H -->

Important: Uppercase A aur lowercase a ka ASCII code different hai:
- A = 41H
- a = 61H
Control characters ka introduction
Hex	   Decimal	Name	Purpose
07H	   7	    BEL	    Bell
08H	   8	    BS	    Backspace
09H	   9	    HT	    Horizontal Tab
0AH	   10	    LF	    Line Feed
0DH	   13	    CR	    Carriage Return

Yeh control characters tumhari Lab 03 mein specially important honge.

11. Lab 01 aur Lab 02 ka difference
Feature	Lab 01	Lab 02
Main task	Character display	Character input + display
Input function	Not used	AH = 01H
Output function	AH = 02H	AH = 02H
Character source	Program mein fixed	Keyboard
Character register	DL	AL, then DL
Termination	AH = 4CH	AH = 4CH

Remember this sequence:
MOV AH, 1
INT 21H       ; Input character in AL

MOV AH, 2
MOV DL, AL    ; Copy input to DL
INT 21H       ; Display character

MOV AH, 4CH
INT 21H       ; Terminate


1. Assemble the source code
   C:\masm\bin>masm prog_name.asm;
   MASM source code ko object file mein assemble karta hai.

2. Link the object code
   C:\masm\bin>link prog_name;
   Linker executable file create karta hai.

3. Execute the program
   C:\masm\bin>prog_name
   Ab keyboard se character input karo.

Lab test tip: Tumhari Lab 01 sheet mein TASM/TLINK commands hain, jab ke Lab 02 sheet mein MASM/LINK commands hain. Apne university lab ke installed assembler aur instructor ke bataye hue commands follow karna.

## Common mistakes aur debugging
Mistake	                          Problem
MOV AH, 1 ke baad INT 21H miss	  Keyboard input function execute nahi hoga
MOV DL, AL miss	                  Input character output register mein copy nahi hoga
MOV AH, 2 miss	                  DOS function 02 select nahi hoga
MOV AH, 4CH miss	              Program proper DOS termination nahi karega
MOV DL, AH likhna	              Wrong register se data copy hoga
MOV AL, DL likhna	              Copy ki direction reverse ho jayegi

Special exam trap: MOV DL, AL aur MOV AL, DL same nahi hain. Source aur destination ki position important hoti hai.


# University viva questions
Q1. What is the purpose of DOS function 01H?

It reads a single character from the keyboard, echoes it to the screen, and returns its ASCII code in the AL register.

Q2. Which register stores the input character?

The AL register.

Q3. What is the purpose of DOS function 02H?

It displays a single character whose ASCII code is stored in the DL register.

Q4. Why do we use MOV DL, AL?

To copy the input character's ASCII code from AL into DL for display through DOS function 02H.

Q5. What is the difference between AH and AL?

AH is the high 8-bit part of AX, while AL is the low 8-bit part of AX.

Q6. Does function 01H automatically display the typed character?

Yes. Function 01H echoes the character to the screen.

Q7. What is the ASCII code of A?

Decimal 65 and hexadecimal 41H.

Q8. What is the purpose of INT 21H?

It invokes DOS services according to the function number in AH.

Q9. What does MOV do?

It copies data from the source operand to the destination operand.

Q10. Why is the character copied to DL?

Because DOS function 02H expects the character to be displayed in DL.

# Lab 02 — Practical and MCQ test

1. DOS function 01H is used to:
A. Display a character
B. Input a character
C. Display a string
D. Terminate a program

2. After DOS function 01H, the input character is returned in:
A. AH
B. DL
C. AL
D. DH

3. Which register is used by DOS function 02H for character output?
A. AL
B. DL
C. AH
D. BL

4. What does MOV DL, AL do?
A. Copies DL into AL
B. Copies AL into DL
C. Clears AL
D. Terminates the program

5. What is the hexadecimal ASCII code of uppercase A?
A. 61H
B. 41H
C. 42H
D. 31H

6. Why might the input character appear twice in Lab 02?
A. The assembler duplicates it
B. Function 01H echoes it and function 02H displays it again
C. AH is 16-bit
D. The linker repeats the program

7. Which register selects the DOS function?
A. AH
B. AL
C. DL
D. DH

8. Which instruction selects program termination?
A. MOV AH, 01H
B. MOV AH, 02H
C. MOV AH, 09H
D. MOV AH, 4CH

9. If AL = 42H, which character does it represent?
A. A
B. B
C. b
D. 2

10. What does INT 21H invoke?
A. BIOS setup only
B. DOS services
C. The assembler
D. The linker


# Practical task — khud code likho
Ab yeh task complete karo:
Task: Keyboard se aik character input lo aur usay screen par display karo.

Requirements:
- AH = 01H use karo.
- Input character AL mein receive karo.
- MOV DL, AL se character copy karo.
- AH = 02H ke through display karo.
- AH = 4CH se program terminate karo.












