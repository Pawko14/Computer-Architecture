.686
.model flat

public _kwadrat

.code
_kwadrat PROC
push ebp 
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8]
cmp esi,0
je Zero
cmp esi,1
je Jeden

mov edi,esi
dec esi
dec esi
push esi
call _kwadrat
add esp,4

shl edi,2

add eax,edi
sub eax,4 
jmp koniec

Jeden:
mov eax,1
jmp koniec

Zero:
mov eax,0
jmp koniec

koniec:
pop edi
pop esi
pop ebx
pop ebp
ret
_kwadrat ENDP
END