.686
.model flat

public _PI1

.code
_PI1 PROC
push ebp
mov ebp,esp
sub esp,0
push ebx
push esi
push edi

mov esi,2
mov edi,1
mov ecx,[ebp+8]


finit 
push dword ptr 2
fild dword ptr [esp]
add esp,4

ptl:
dec ecx
cmp ecx,-1
je koniec

push esi
fild dword ptr [esp]
add esp, 4
push edi
fild dword ptr [esp]
add esp, 4

fdiv
fmul

omin:
cmp esi,edi
ja Dodajedi
jb Dodajesi

Dodajesi:
add esi,2
jmp ptl
Dodajedi:
add edi,2
jmp ptl
koniec:

add esp,0
pop edi
pop esi
pop ebx
pop ebp
ret
_PI1 ENDP
END