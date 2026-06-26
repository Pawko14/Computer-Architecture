.686
.model flat

public _liczba_procesorow
extern _malloc : PROC
extern _GetSystemInfo@4 : PROC

.code 
_liczba_procesorow PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

push dword ptr 36
call _malloc 
add esp,4

mov edi,eax

push eax
call _GetSystemInfo@4 ; std call nie czyscisz

mov eax,[edi+20]

pop edi
pop esi
pop ebx
pop ebp
ret
_liczba_procesorow ENDP
END