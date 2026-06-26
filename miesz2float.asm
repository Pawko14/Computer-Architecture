.686
.model flat

public _miesz2float

.code
_miesz2float PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; MIESZ32

mov ecx,0
mov ebx,eax


clc
ptl:
rcl ebx,1
jc jeden
inc ecx
jmp ptl

jeden:
mov edx,23
sub edx,ecx 
;mov ecx,edx
add edx,127 ; wykladnik
shl edx, 23 ; W w pozycji do or 
; teraz trzeba ta pierwsza jedynke popchac na bit 22 

mov esi,31
sub esi,ecx
mov ecx,esi

ptl1:
cmp ecx,22
je koniec
jg odejmij
jl dodaj

odejmij:
shr eax,1
dec ecx
jmp ptl1

dodaj:
shl eax,1
inc ecx
jmp ptl1

koniec:
btr eax,22
;no to teraz jest mantysa w 0-22 bit eax, wiec dobrze 
and eax,007fffffh
or eax,edx

finit 
push eax
fld dword ptr [esp]
add esp, 4

pop edi
pop esi
pop ebx
pop ebp
ret
_miesz2float ENDP
END