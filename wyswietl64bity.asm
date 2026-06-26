.686
.model flat

public _wyswietl64bity
extern __write : PROC
extern _malloc : PROC

.code 
_wyswietl64bity PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,8
call _malloc
add esp,4

mov ebx,[ebp+8] ; mniejsza czesc
mov ecx,[ebp+12] ; wieksza

mov [eax],ebx
mov [eax+4],ecx

push dword ptr 8
push eax
push 1
call __write
add esp, 12

pop edi
pop esi
pop ebx
pop ebp
_wyswietl64bity ENDP
END