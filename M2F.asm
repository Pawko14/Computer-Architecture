.686
.model flat

public _M2F

.code 
_M2F PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

finit 

mov ebx,[ebp+8] ; liczba miesz32
mov ecx, 31 ; najstarszy bit

mov edx,150 ; 127+23
clc 

ptl:
shl ebx,1
jc pierwszeJeden
dec ecx
dec edx
cmp ecx,-1 ; przypadek zero
je zero
jmp ptl

pierwszeJeden: ;mamy teraz w carry pierwsze jeden i musimy je ruszyc na 23 bit i usunac dla niejawnosci 1
rcr ebx,1
shr ebx,8 ; 1 na 23 bitcie
btr ebx,23 ; mantysa bity 22-0 

shl edx,23
mov eax,0
or eax,edx ; BZ+W
or eax,ebx ; BZ + W + M

push eax
fld dword ptr [esp]
add esp,4
jmp koniec

zero:
fldz 
jmp koniec

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_M2F ENDP
END