.686
.model flat

public _x

.code
_x PROC
push ebp
mov ebp, esp
push ebx
push esi
push edi

mov ebx,[ebp+8]
ror ebx,7
cmp ebx,0
je zero
stc
jmp koniec
zero:
clc
jmp koniec
koniec:
pop edi
pop esi
pop ebx
pop ebp
_x ENDP
END