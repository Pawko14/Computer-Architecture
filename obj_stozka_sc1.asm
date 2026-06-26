.686
.model flat

public _obj_stozka_sc1

.data 
trzy dd 3.0

.code
_obj_stozka_sc1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; r 
mov ebx,[ebp+12] ; R
mov ecx,[ebp+16] ; h

finit 

fldpi
fld dword ptr trzy
fdiv ; pi/3 to tak samo jak fidvp 
push ecx 
fld dword ptr [esp] ; h
add esp,4
fmul ;pi/3 *h

push ebx
fld dword ptr [esp] ; R
fld dword ptr [esp] ; R

fmul ; R^2 , pi/3 * h

fld dword ptr [esp] ; R
add esp,4

push eax
fld dword ptr [esp] ; r
fmul
fadd ; R^2 + Rr, pi/3 * h 

fld dword ptr [esp] ; r
fld dword ptr [esp] ; r

add esp,4

fmul 
fadd 
fmul ;wynik w st(0)

pop edi
pop esi
pop ebx
pop ebp
ret
_obj_stozka_sc1 ENDP
END