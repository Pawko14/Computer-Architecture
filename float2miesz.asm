.686
.model flat
public _float2miesz
.code
_float2miesz PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8]
mov ebx,[eax] ; q
mov eax,ebx ; q
btr ebx,31
shr ebx,23 ; W
shl eax,9
shr eax,9 ; Mantysa
xor edx,edx
bts eax,23 ; ustawiamy jawne 1

ptl1:
cmp edx,1 ; dopoki jawna jedynka nie wskoczy na 32 bit 
jne Przesun

sub ebx,127
ptl:
cmp ebx,0
jg wieksza
jl mniejsza
je koniec

wieksza:
shl eax,1
rcl edx,1
dec ebx
jmp ptl

mniejsza: 
shr edx,1
rcr eax,1
inc ebx
jmp ptl

Przesun:
shl eax,1
rcl edx,1
jmp ptl1

koniec: ; wynik jest w edx:eax


pop edi
pop esi
pop ebx
pop ebp
ret 
_float2miesz ENDP
END