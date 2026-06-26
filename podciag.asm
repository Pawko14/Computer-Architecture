.686
.model flat

public _podciag

.code
_podciag PROC
push ebp
mov ebp,esp
sub esp,8
push ebx
push edi 
push esi

mov [ebp-4],dword ptr 0
mov esi,[ebp+8] ; t1
mov edi,[ebp+12] ; t2
mov ecx,0
mov edx,0

ptl:
mov eax,[esi][4*edx]
mov ebx,[edi][4*edx]

cmp eax,0
je koniec

cmp eax,ebx
jne dalej
inc ecx
inc edx
jmp ptl

dalej:
cmp ecx,0
jne dalej1
inc edx
jmp ptl

dalej1:
cmp ecx,[ebp-4]
ja zmien
mov ecx,0
inc edx
jmp ptl

zmien:
mov [ebp-4],ecx
lea ecx,[edi+4*edx]
mov [ebp-8],ecx
mov ecx,0
inc edx
jmp ptl

koniec:

mov eax,[ebp-8]
mov ecx,[ebp-4]
shl ecx,2
sub eax,ecx ; jest wskaznik na element najdluzszy

add esp,8
pop esi
pop edi
pop ebx
pop ebp
ret
_podciag ENDP
END