.686
.model flat

public _roznica

.code
_roznica PROC
push ebp
mov ebp,esp
push ebx

mov ebx,[ebp+8]
mov eax,[ebx]

mov ebx,[ebp+12]
mov ebx,[ebx]
mov ebx,[ebx]

sub eax,ebx

pop ebx
pop ebp
ret
_roznica ENDP
END