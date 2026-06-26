.686
.model flat

public _szeregx1

.code
_szeregx1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

finit 

mov ebx,[ebp+8] ; n
inc ebx
mov ecx,2

ptl:
push ecx
fld1
fild dword ptr [esp]
add esp,4
fdiv
cmp ecx,2
je dalej
fadd
dalej:
cmp ecx,ebx
je koniec
inc ecx
jmp ptl

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_szeregx1 ENDP
END