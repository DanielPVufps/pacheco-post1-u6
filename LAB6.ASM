org 100h

jmp inicio

valor_a   dw 45
valor_b   dw 12
resultado dw 0
contador  db 5
mascara   db 0Fh

inicio:

; Transferencia
MOV ax, [valor_a]
MOV bx, [valor_b]

MOV cx, ax
MOV dx, bx

LEA si, [valor_a]
MOV ax, [si]

XCHG cx, dx
XCHG cx, dx

PUSH ax
MOV ax, 0FFFFh
POP ax

; Aritmética
MOV ax, [valor_a]
ADD ax, [valor_b]
MOV [resultado], ax

MOV ax, [valor_b]
SUB ax, [valor_a]

MOV ax, [valor_a]
INC ax
DEC ax

MOV al, 10
MOV bl, 7
MUL bl

MOV ax, 100
MOV bl, 7
DIV bl

; Lógica
MOV al, 0B7h
AND al, [mascara]

MOV al, 0B7h
OR al, 0F0h

MOV al, 0AAh
XOR al, 0FFh

XOR bx, bx

MOV al, 0B7h
TEST al, 01h

MOV al, 08h
SHL al, 2
SHR al, 1

; Control de flujo
MOV ax, [valor_a]
CMP ax, [valor_b]

JG mayor
JE igual

XOR cx, cx
JMP fin_cmp

mayor:
MOV cx, 1
JMP fin_cmp

igual:
MOV cx, 2

fin_cmp:

; Bucle
MOV ax, 1
MOV cx, 5
MOV bx, 1

bucle:
MUL bx
INC bx
LOOP bucle

INT 20h