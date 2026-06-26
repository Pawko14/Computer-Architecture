.686
.model flat

public _obj_stozka_sc
.data

trzy dd 3.0

.code
_obj_stozka_sc PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; r
mov ebx,[ebp+12] ; R
mov edx,[ebp+16] ; h

finit 

fldpi
fld dword ptr trzy
fdiv ; pi/3

push edx
fld dword ptr [esp] ; h
add esp, 4

fmul ; pi/3 * h

push ebx
fld dword ptr [esp] ; R
fld dword ptr [esp] ; R

fmul ; R^2 , pi/3 * h

fld dword ptr [esp] ; R
add esp, 4

push eax
fld dword ptr [esp] ; r

fmul 
fadd ; Rr + RR, pi..

fld dword ptr [esp] ; r
fld dword ptr [esp] ; r
add esp, 4

fmul 
fadd 
fmul

pop edi
pop esi
pop ebx
pop ebp
ret
_obj_stozka_sc ENDP
END