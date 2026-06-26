.686
.model flat

public _F2H

.code 
_F2H PROC
push ebp
mov ebp,esp
push ebx 
push esi
push edi

mov ebx,[ebp+8] ;float 
mov ecx,ebx ; float 
shl ecx,9 ; usuwasz BZ + W
shr ecx,9 ; wracasz 
shr ecx,13 ; usuwasz 13 najmniejszych bitow mantysy

btr ebx,31 ; sprawdzasz czy na minusie
jc minus
mov ax,0 ; jak nie - to zero
dalej:
shr ebx,23; wykladnik w bl - usuwasz mantyse wykladnik 8 bitow w bl 
sub bl,127 ; usuwasz przesuniecie
add bl, 15 ; dodajesz przesuniecie 
shl bx, 10 ; przesuwasz na miejsce W
btr bx,15 ; usuwasz najwyzszy bit
or ax,bx ; BZ + W
or ax,cx ; BZ + W + M
jmp koniec

minus:
mov ax,8000H ; ustwiasz najstarszy bit jak na minusie
jmp dalej

koniec: 

pop edi
pop esi
pop ebx
pop ebp
ret
_F2H ENDP
END