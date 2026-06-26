.686
.model flat

public _NWD

.code
_NWD PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; x
mov edi,[ebp+12] ; y

cmp esi,edi
je rowne 

cmp esi,edi
ja wieksze

cmp esi,edi
jb mniejsze

wieksze:
sub esi,edi
push edi
push esi
call _NWD
add esp, 8
jmp koniec

mniejsze:
sub edi,esi
push edi
push esi
call _NWD
add esp, 8
jmp koniec

rowne:
mov eax, esi
jmp koniec 

koniec: 

pop edi 
pop esi
pop ebx
pop ebp
ret
_NWD ENDP
END