.686
.model flat

public _nowy_exp

.data

wartosc dd ?

.code

_nowy_exp PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; float 

mov wartosc,eax

finit 
fld1
fld dword ptr wartosc
fadd ; 1+x/1

mov ecx,2

ptl:
cmp ecx,20
je koniec

mov ebx,0

fld dword ptr wartosc
inc ebx
ptl1:
fld dword ptr wartosc
fmul
inc ebx
cmp ebx,ecx
jne ptl1

mov ebx,1
push ebx
fild dword ptr [esp]
add esp,4

ptl2:
inc ebx
push ebx
fild dword ptr [esp]
fmul
add esp,4
cmp ebx,ecx
jne ptl2

dalej:
fdiv
fadd 

inc ecx
jmp ptl


koniec:
pop edi
pop esi
pop ebx
pop ebp
ret
_nowy_exp ENDP
END