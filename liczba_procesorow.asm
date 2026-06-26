.686
.model flat

public _liczba_procesorow1
extern _GetSystemInfo@4 : PROC

.code 
_liczba_procesorow1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi
sub esp,36

mov edi,esp

push edi
call _GetSystemInfo@4 ; std call nie czyscisz

mov eax,[edi+20]

add esp,36

pop edi
pop esi
pop ebx
pop ebp
ret
_liczba_procesorow1 ENDP
END