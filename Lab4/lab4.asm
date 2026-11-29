; .MODEL SMALL is an assembler directive that selects the Small memory model.
; - Code segment mein instructions hoti hain.
; - Data segment mein variables aur strings hoti hain.
; - Small model mein code aur data segment aam tor par maximum 64 KB each ho sakte hain.
; Yeh CPU ki executable instruction nahi, assembler directive hai
.model small

; This directive reserves memory space for the program's stack.
; Yani 256 bytes stack ke liye reserve kiye jate hain.
.stack 100h

; .DATA marks the beginning of the data segment.
; Iske baad hum apne program ke variables, constants aur strings define karte hain.
.data
; STRING_1	Variable ka naam
; DB	Define Byte directive
; 'Assembly Language$'	String data
; DB is an assembler directive used to define byte-sized data in memory.
; Roman Urdu: DB ka matlab Define Byte hai. Yeh assembler ko batata hai ke memory mein byte-sized values reserve aur initialize karni hain.
; STRING_1 variable mein characters ki string store ho rahi hai.
; end par $ terminator hoga.
string_1 db 'Assembly Language$'

; .CODE code segment ka start batata hai.
.code
; MAIN procedure ka naam hai. PROC procedure start karta hai.
; Ab is procedure ke andar program ki executable instructions aayengi.
main proc

; This instruction loads the address of the program's data segment into the AX register.
; @DATA assembler ka special expression hai jo data segment ka address represent karta hai. Is instruction se hum data segment ka address AX register mein load karte hain.
; - MOV = data copy karna.
; - AX = destination register.
; - @DATA = data segment ka address.
mov ax, @data
; This instruction copies the data segment address from AX into the DS register.
; Ab AX mein data segment ka address mojood hai. Hum usay DS register mein copy kar dete hain.
; DS ka full form hai Data Segment.
; DS register data segment ka base address hold karta hai. Jab program data variables access karta hai, processor DS ke through unka segment identify karta hai.
mov ds, ax

; LEA = Load Effective Address
; English definition: LEA loads the effective address (offset) of a memory operand into a register.
; Roman Urdu: Yeh instruction string ka address DX register mein load karti hai, string ke actual characters nahi.
LEA dx, string_1
; String display function: This instruction loads DOS function number 09H into the AH register to select the string-display service.
; AH mein 09H load karne ka matlab hai DOS ko batana ke hum aik string display karna chahte hain.
mov ah, 9
; It invokes DOS interrupt 21H to execute the selected function.
; Ab DOS AH mein function number dekhega. 09H milne par DOS DS:DX se string read karega aur $ milne tak screen par display karta rahega.
int 21h

; AH = 4CH → DOS program termination function.
; INT 21H → DOS ko call karta hai.
; DOS program terminate karta hai aur control operating system ko wapas mil jata hai.
mov ah, 4ch
int 21h

; ENDP → MAIN procedure close karta hai.
; END MAIN → Source program end aur entry point MAIN define karta hai.
main endp
end main

; Lab 04 mein DX use ho raha hai, kyun ke function 09H ko string ka starting address chahiye.
; Function 09H ke liye:
; - DS = string ka segment.
; - DX = string ka offset.
; Dono mil kar string ka memory address identify karte hain: DS:DX.
; Expected output: Assembly Language
; The string displayed on the screen.

; Assemble the source code
; C:\masm\bin>masm progname.asm;
; MASM source code ko object file mein assemble karta hai.

; Link the object code
; C:\masm\bin>link progname;
; Linker object file se executable program create karta hai.

; Execute the program
; C:\masm\bin>progname
; Screen par tumhari string display hogi.
