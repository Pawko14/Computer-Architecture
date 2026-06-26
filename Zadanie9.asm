; jak chce zeby to dzialalo to main zamiast nazwy nie 
.686
.model flat

public _y

.code
_y PROC
push ebp
mov ebp, esp
push ebx
push esi
push edi

mov ebx,[ebp+8]
and ebx,0FFFFFFC0H
bt ebx,7
jnc dalej

add ebx,128

dalej:
btr ebx,7

pop edi
pop esi
pop ebx
pop ebp
ret
_y ENDP
END