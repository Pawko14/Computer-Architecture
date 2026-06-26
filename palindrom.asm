.686
.model flat

public _palindrom 
extern _malloc : PROC

.code
_palindrom PROC
push ebp
mov ebp,esp
sub esp,4
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tekst
xor edi,edi

push dword ptr 120
call _malloc 
add esp, 4

mov [ebp-4],eax ;; wskaznik na malloc
mov ecx,0
mov edx,4

ptl:
movzx eax,word ptr [esi][edi]
add edi,edx
movzx ebx,word ptr [esi+edi] 
cmp eax,ebx
je zapisz
sub edi,2
mov edx,4
jmp ptl

zapisz:
push edx
push edi

mov eax,[ebp-4]
ptl1:
mov bx,[esi][edi]
mov [eax][ecx],bx
add ecx,2
sub edx,2
sub edi,2
cmp edx, 0
jne ptl1

pop edi
pop edx


porownujDalej:

add edx,4
sub edi,edx
cmp edi, 0
jb KoniecTablicyLewo

mov ax,word ptr [esi][edi]
add edi, edx
mov bx,word ptr [esi][edi]
cmp ax,bx
je zapisz
shr edx,1
sub edi,edx
mov edx, 4
jmp ptl

KoniecTablicyLewo:
shr edx,1
add edi,edx
mov edx,4 
jmp ptl


add esp,4
pop edi
pop esi
pop ebx
pop ebp
ret
_palindrom ENDP
END