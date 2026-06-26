.686
.model flat

extern _malloc : PROC

public _komunikat

.code

_komunikat PROC
push ebp
mov ebp,esp
push ebx
push edx
push esi
push edi

xor ecx,ecx
xor esi,esi
mov edx, [ebp+8]
ptl1:
mov bh,byte ptr [edx][esi]
cmp bh,0
je dalej
inc esi
inc ecx
jmp ptl1

dalej:
push ecx
inc ecx
add ecx, 5
shl ecx,2
push ecx
call _malloc
add esp,4
;adres nowej tablicy w esi
pop ecx
mov esi,eax
mov edi,0
mov edx, [ebp+8]
ptl2:
mov bh,byte ptr [edx][edi]
mov [esi],bh
inc esi
inc edi
dec ecx
cmp ecx,0
je dalej1
jmp ptl2

dalej1:
mov bh,'B'
mov [esi],bh
inc esi
mov bh,'l'
mov [esi],bh
inc esi
mov bh,'a'
mov [esi],bh
inc esi
mov bh,'d'
mov [esi],bh
inc esi
mov bh,'.'
mov [esi],bh
inc esi
mov bh,0
mov [esi],bh
inc esi

pop edi
pop esi
pop edx
pop ebx
pop ebp
ret 

_komunikat ENDP
END