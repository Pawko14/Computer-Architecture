.686
.model flat

public _ciag

.data 
trzy dd 3.0

.code 
_ciag PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov ebx,[ebp+8]
mov esi,[ebx] ; liczba x

cmp esi, 1
je jeden

cmp esi, 2
je dwa

;petla glowna 
dec esi
mov [ebx],esi
push ebx
call _ciag
add esp, 4
fld dword ptr trzy
fxch
fsub ; 3-tara
push esi
fild dword ptr [esp]
fdiv
add esp, 4
jmp koniec 

jeden:
mov eax,5
push eax 
fild dword ptr [esp]
add esp, 4
jmp koniec

dwa:
mov eax, 6
push eax 
fild dword ptr [esp]
add esp, 4
jmp koniec


koniec:
pop edi
pop esi
pop ebx
pop ebp
ret
_ciag ENDP
END