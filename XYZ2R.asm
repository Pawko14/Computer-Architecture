.686
.model flat

public _XYZ2R
extern _malloc : PROC

.data 
x1 dd 3.063
x2 dd 1.393
x3 dd 0.476

.code
_XYZ2R PROC
push ebp
mov ebp, esp
push ebx
push esi
push edi

mov ebx, [ebp+8] ; wskaznik
mov ecx,[ebp+12] ; n
mov eax, 4
mul ecx

push eax
call _malloc 
add esp,4


mov esi, eax ; wskaznik na malloc
xor edi,edi

mov ecx,[ebp+12] ; n (_malloc moze cos zmieniac w ecx)
mov eax,3
mul ecx
mov ecx,eax
mov eax,0

ptl:
mov edx,[ebx][4*edi]
push edx ; 
fld dword ptr [esp]
fld dword ptr x1
fmul ;3,063*x
add esp, 4

mov edx,[ebx][4*edi+4]
push edx 
fld dword ptr [esp]
fld dword ptr x2
add esp, 4
fmul 
fsub ; 3,063x - 1,393y

mov edx,[ebx+4*edi+8]
push edx
fld dword ptr [esp]
fld dword ptr x3
add esp, 4
fmul 
fsub ; 3,063x - 1,393y - 0,476z 

fstp dword ptr [esi][4*eax]
add edi,3
inc eax
cmp edi ,ecx
je koniec 
jmp ptl

koniec:

mov eax,esi

pop edi
pop esi
pop ebx
pop ebp
ret
_XYZ2R ENDP
END