.686
.model flat

public _pole_kola
.data 
wynik dd ?
.code
_pole_kola PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8]; wskaznik na float
mov eax,[eax];float
finit
push eax
fld dword ptr[esp]
fld dword ptr[esp]
add esp,4
fmul;r^2
fldpi
fmul;pi*r^2 w st(0)

fst dword ptr wynik
pop edi
pop esi
pop ebx
pop ebp
ret
_pole_kola ENDP
END