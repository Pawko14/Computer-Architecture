.686
.model flat

public _floatToFR24

.code
_floatToFR24 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi
mov esi,0
mov eax,[ebp+8] ; float a
; bit 31- bit znaku ; 0 - 22 mantysa ; 23 - 30 wykladnik 

shl eax,1
shr eax,24
sub al,127
add al,63
shl eax,16
or esi,eax

mov edx,[ebp+8]
shl edx,9
shr edx, 16
or esi,edx

mov edx,[ebp+8]
btr edx,31
jnc koniec
or esi,80000000H

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_floatToFR24 ENDP
END