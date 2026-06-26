.686
.model flat

public _szukaj_elem_min

.code
_szukaj_elem_min PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov edx,0
mov edi, 0FFFFFFFFH
;Pierwszy element tablicy w ebx
mov ebx,[ebp+8]
;Ilosc elementow w ecx
mov ecx,[ebp+12]

xor esi,esi

ptl:
mov eax, [ebx][4*esi]
cmp eax,edi
jb mniejsza
jmp czykoniec

mniejsza:
mov edi,eax
mov edx,ebx
add edx,esi
add edx,esi
add edx,esi
add edx,esi
jmp czykoniec

czykoniec:
inc esi
cmp ecx, esi
je koniec 
jmp ptl


koniec:
mov eax,edx
pop edi 
pop esi
pop ebx
pop ebp
ret
_szukaj_elem_min ENDP
END