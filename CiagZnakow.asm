.686
.model flat

public _CiagZnakow
extern _malloc : PROC
extern __write : PROC
.code
_CiagZnakow PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na ciag znakow
mov ebx,[ebp+12] ; n

shl ebx,1
push ebx
call _malloc
add esp,4

mov edx,eax
mov edi,0
mov ecx,0
ptl:
mov ah,byte ptr [esi][ecx]
cmp ah,0
je koniec
mov byte ptr [edx][edi],ah
inc edi
mov byte ptr [edx][edi],32
inc edi
inc ecx
jmp ptl

koniec:


push ebx
push edx
push 1
call __write

add esp, 12

pop edi
pop esi
pop ebx
pop ebp
ret
_CiagZnakow ENDP
END