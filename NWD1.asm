.686
.model flat

public _NWD1

.code
_NWD1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov ebx,[ebp+8];a
mov esi,[ebp+12];b

cmp ebx,esi
je rowne
ja aMinusB ; a>b
jb bMinusA ; b>a

aMinusB:
push esi
sub ebx,esi
push ebx
call _NWD1
add esp, 8
jmp koniec

bMinusA:
sub esi,ebx
push esi
push ebx
call _NWD1
add esp,8
jmp koniec

rowne:
mov eax,ebx

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_NWD1 ENDP
END