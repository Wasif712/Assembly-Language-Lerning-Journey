# ASCII kya hota hai?
ASCII stands for American Standard Code for Information Interchange. It is a character encoding standard that assigns numeric codes to letters, digits, symbols, and control characters.
Computer characters ko numbers ki form mein represent karta hai. ASCII standard har character ko aik numeric code deta hai. Kuch codes normal letters aur symbols ke liye hote hain, jab ke kuch codes special control operations ke liye hote hain.

ASCII codes ki range:
- 0–31: Control characters.
- 32–126: Printable characters.
- 127: DEL (Delete).

Example:
Character	Decimal	   Hexadecimal
A	        65	       41H
B	        66	       42H
a	        97	       61H
0	        48	       30H
Space	    32	       20H
A aik printable character hai, jab ke 07H aik control character hai.

# Control characters kya hote hain?
definition: Control characters are non-printable ASCII characters used to control text display, cursor movement, and certain device operations.
Control characters normal letters ya numbers ki tarah screen par nazar nahi aate. Yeh screen ya output device ko koi special action perform karne ka signal dete hain.

Example:
- BELL → beep sound.
- BACKSPACE → cursor ko aik position peeche le jana.
- TAB → cursor ko next tab position par le jana.
- LINE FEED → next line par jana.
- CARRIAGE RETURN → cursor ko current line ke start par lana.

# BEL — Bell
Hex: 07H
Decimal: 7
Purpose: Bell/beep sound produce karna.
Roman Urdu: Jab terminal support karta ho, BEL code se beep sound aa sakti hai. Yeh screen par normal letter print nahi karta.

# BS — Backspace
Hex: 08H
Decimal: 8
Purpose: Cursor ko aik position peeche move karna.
Roman Urdu: Backspace cursor ko previous position par le jata hai. Character delete hona terminal ke behavior aur aage ke output par depend karta hai.

# HT — Horizontal Tab
Hex: 09H
Decimal: 9
Purpose: Cursor ko next horizontal tab stop par move karna.
Roman Urdu: Tab key jaisa effect deta hai. Cursor ko aglay tab position par le jata hai.

# LF — Line Feed
Hex: 0AH
Decimal: 10
Purpose: Cursor ko next line par move karna.
Roman Urdu: Line Feed cursor ko aglay row par le jata hai. Yeh apne aap cursor ko line ke start par le jana zaroori nahi karta.

# CR — Carriage Return
Hex: 0DH
Decimal: 13
Purpose: Cursor ko current line ke beginning par move karna.
Roman Urdu: Carriage Return cursor ko usi line ke bilkul start par le aata hai.

## Important difference: LF vs CR
- LF (0AH) = next line.
- CR (0DH) = current line ka start.
- DOS text output mein new line ke liye aksar dono codes 0DH, 0AH use hote hain.

## Assembler aur Linker ka difference
- MASM: Assembly source code ko assemble karta hai.
- LINK: Object file ko executable program mein link karta hai.
- EXE: Executable program file hoti hai.

# Lab 03 ke important concepts — quick revision
Concept	Meaning
ASCII	Character encoding standard
Control character	Special operation ke liye code
BEL (07H)	Bell
BS (08H)	Backspace
HT (09H)	Horizontal Tab
LF (0AH)	Line Feed
CR (0DH)	Carriage Return
AH = 02H	DOS character-output function
DL	Output character/control code
INT 21H	DOS interrupt service
AH = 4CH	Terminate program

# University viva questions
Q1. What is the full form of ASCII?

American Standard Code for Information Interchange.

Q2. What is a control character?

A control character is a non-printable character used to control text display or device operations.

Q3. What is the ASCII code of BELL?

Hexadecimal 07H, decimal 7.

Q4. What is the purpose of BEL?

It produces a bell or beep sound when supported by the output terminal.

Q5. What is the hexadecimal code of BACKSPACE?

08H.

Q6. What is the purpose of TAB?

It moves the cursor to the next horizontal tab position.

Q7. What is the difference between LF and CR?

LF moves the cursor to the next line, while CR moves it to the beginning of the current line.

Q8. Which register contains the control code in this program?

DL register.

Q9. Which DOS function is used to output a character?

DOS function 02H.

Q10. What does INT 21H do?

It calls DOS services based on the function number stored in AH.

Q11. Why is 07H written with H?

H indicates that the number is hexadecimal.

Q12. Does BEL always produce a sound?

No. It depends on the terminal or environment supporting the bell operation.

12. Lab 03 — MCQ test
Ab apni understanding check karo. Answers select karo; submit karne ke baad score aur explanations milengi.
Lab 03 MCQ Test
0/10 answered

1. What is the hexadecimal ASCII code of BELL?
A. 08H
B. 07H
C. 09H
D. 0AH

2. Which ASCII control code represents BACKSPACE?
A. 08H
B. 07H
C. 0DH
D. 09H

3. Which code represents Horizontal Tab?
A. 0AH
B. 0DH
C. 09H
D. 07H

4. What is the hexadecimal code for Line Feed?
A. 0DH
B. 08H
C. 0AH
D. 07H

5. What is the hexadecimal code for Carriage Return?
A. 0DH
B. 09H
C. 0AH
D. 08H

6. Which register holds the control code for DOS function 02H?
A. AH
B. AL
C. DL
D. DH

7. What does MOV AH, 2 select?
A. Keyboard input
B. Character output
C. Program termination
D. String input

8. What is the decimal value of 0AH?
A. 7
B. 8
C. 9
D. 10

9. Which pair is commonly used for a new line in DOS text output?
A. 07H and 08H
B. 09H and 07H
C. 0DH and 0AH
D. 08H and 09H

10. Does the BEL code always make an audible sound?
A. Yes, always
B. Only if the terminal supports it
C. Only in MASM
D. Only when AH = 4CH

# Submit MCQs
1. Practical task — khud program likho
Task: Aisa complete MASM program likho jo:
1. AH = 02H set kare.
2. DL = 09H set karke TAB control code test kare.
3. DL = 0DH aur DL = 0AH se new line operation perform kare.
4. Program ko AH = 4CH se terminate kare.