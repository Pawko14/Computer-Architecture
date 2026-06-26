.686
.model flat

public _szereg

.code
_szereg PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

finit

mov ebx,[ebp+8] ; n

cmp ebx,1
je Jeden
ja Dalej

Jeden:
fld1
push dword ptr 2
fild dword ptr [esp]
add esp,4
fdiv ; na st(0) - 1/2
jmp koniec

Dalej:
dec ebx
push ebx
call _szereg ; na stosie st(0) = szereg(n-1)
add esp ,4
fld1
add ebx, 2
push ebx
fild dword ptr [esp]
add esp,4

fdiv
fadd

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_szereg ENDP
END