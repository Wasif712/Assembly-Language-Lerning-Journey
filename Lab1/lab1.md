## Step 1 - Assemble
C:\tasm>tasm prog_name.asm;
TASM source code ko assemble karke object file banata hai, aam tor par prog_name.obj.

## Step 2 - Link
C:\tasm>tlink prog_name;
TLINK object file ko link karke executable program banata hai, aam tor par prog_name.exe.

## Step 3 — Execute
C:\tasm>prog_name
TLINK object file ko link karke executable program banata hai, aam tor par prog_name.exe.

## Step 4 — Execute
C:\tasm>prog_name
Program run hoga aur * display karega.

# University lab viva — important questions

Q1. What is Assembly Language?

Assembly Language is a low-level programming language that uses mnemonic instructions to communicate with a processor.

Q2. What is MOV?

MOV is an instruction used to copy data from a source operand to a destination operand.

Q3. What is the purpose of AH in Lab 01?

AH contains the DOS function number.

Q4. What is the purpose of DL?

DL holds the character that needs to be displayed using DOS function 02H.

Q5. What is INT 21H?

It is a DOS software interrupt used to call DOS services.

Q6. What does AH = 02H do?

It selects the DOS character-output function.

Q7. What does AH = 4CH do?

It selects the DOS program-termination function.

Q8. What is ASCII?

ASCII is a character encoding standard that assigns numeric codes to characters.

Q9. What is the difference between TASM and TLINK?

TASM assembles Assembly source code, whereas TLINK links object code to create an executable program.

Q10. What is the difference between PROC and ENDP?

PROC marks the beginning of a procedure, while ENDP marks its end.

Q11. Assembler vs Linker vs Executable
Term	            Function
Assembler (TASM)	Assembly source ko object code mein convert karta hai
Object file (.OBJ)	Assembled machine-code object aur related information
Linker (TLINK)	    Object file(s) ko link karke executable banata hai
Executable (.EXE)	Run hone wali program file

Viva tip: Assembler aur linker aik cheez nahi hain. TASM assembly code assemble karta hai; TLINK object file ko executable mein link karta hai.


# Lab 01 — MCQ Test

1. Which register selects the DOS function for INT 21H?

A. AL

B. AH

C. DL

D. DH




2. Which register holds the character for DOS function 02H?

A. AH

B. AX

C. DL

D. CS




3. What is the hexadecimal ASCII code of *?

A. 21H

B. 2AH

C. 41H

D. 42H




4. What does INT 21H do?

A. Starts TASM

B. Calls a DOS service

C. Creates a register

D. Ends the assembler




5. Which DOS function terminates the program?

A. 01H

B. 02H

C. 09H

D. 4CH




6. What does TASM produce after successful assembly?

A. .EXE file directly

B. .OBJ object file

C. .TXT file

D. .PDF file




7. How many bytes are reserved by .STACK 100H?

A. 100 bytes

B. 16 bytes

C. 256 bytes

D. 512 bytes




8. What is the purpose of .CODE?

A. Defines the stack

B. Starts the code segment

C. Displays a character

D. Terminates DOS




9. Which instruction copies a value into DL?

A. INT

B. END

C. MOV

D. PROC




10. What does TLINK do?

A. Edits source code

B. Links object code into an executable

C. Displays a character

D. Converts ASCII to decimal