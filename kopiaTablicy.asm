.686
.model flat

public _kopiaTablicy

extern _malloc : PROC

.code 
_kopiaTablicy PROC
push ebp
mov ebp, esp
push ebx
push esi
push edi

;adres 
mov esi, [ebp+8]
;dlugosc tablicy
mov eax, [ebp+12]
mov ebx,4
mul ebx
push eax

call _malloc
add esp, 4

mov ecx, [ebp+12]
cmp eax, 0
je koniec

mov edi,eax

ptl:
mov ebx, [esi]
rcr ebx,1
jc niepodzielna
jmp podzielna

niepodzielna:
mov dword ptr [edi], 0
jmp czykoniec

podzielna:
clc
rcl ebx,1
mov dword ptr [edi],ebx
jmp czykoniec 

czykoniec:
add edi, 4
add esi, 4
dec ecx
cmp ecx,0
je koniec
jmp ptl

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_kopiaTablicy ENDP
END