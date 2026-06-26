.686
.model flat

public _razy32

.code
_razy32 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; stan z zadania 
ror eax,23
add al, 5
rol eax ,23 

push eax
fld dword ptr [esp]
add esp,4


pop edi
pop esi
pop ebx
pop ebp
ret
_razy32 ENDP
END