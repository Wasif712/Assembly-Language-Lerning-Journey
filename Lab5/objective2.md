# Objective 2 — Keyboard se two numbers input lena aur add karna
Ab doosra objective: Add two operands (take input) and display result.
Is program mein numbers memory mein pehle se fixed nahi honge. User keyboard se enter karega.
Pehle aik important concept: ASCII input ko number mein convert karna
Jab hum DOS function 01H se keyboard par 5 press karte hain, to AL mein numeric 5 nahi, balkay ASCII code 35H aata hai.
Input	ASCII Hex	Actual numeric value
0	    30H	        0
1	    31H	        1
2	    32H	        2
3	    33H	        3
4	    34H	        4
5	    35H	        5
6	    36H	        6
7	    37H	        7
8	    38H	        8
9	    39H	        9

ASCII se numeric value kaise banate hain?
Formula: \text{Numeric value}=\text{ASCII code}-30H
Example: 35H-30H=05H
Yani ASCII character '5' ko numeric value 5 mein convert kar diya.

# Lab 05 ke important instructions
Instruction	Full meaning / role
MOV	        Data copy karna
ADD	        Addition
SUB	        Subtraction
INT 21H	    DOS service call
DB	        Define Byte
MOV AH, 01H	Keyboard character input
MOV AH, 02H	Single character output
MOV AH, 4CH	Program termination$