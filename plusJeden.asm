.686
.model flat

public _plusJeden

.code
_plusJeden PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; mlodsza czesc - sama mantysa
mov edi,[ebp+12] ; starsza czesc - BZ-1, W-11 , M-20 

mov edx,edi
btr edx,31
shr edx,20

sub edx,1023 ; w edx jest teraz wykladnik 2^k 
mov ecx,edx

mov edx,edi
shl edx,12
mov ebx,1

cmp ecx,20
ja wiecej 

ptl:
rol ebx,1
rol edx,1
bt edx,0
jc jedynka
ptl1:
dec ecx 
cmp ecx,0
je koniec
jmp ptl

wiecej:
mov ecx, 20
mov eax,32

jedynka:
bts ebx,0
jmp ptl1

koniec: 

pop edi
pop esi
pop ebx
pop ebp
ret
_plusJeden ENDP
END	