.686
.model flat

public _aktualna_godzina
extern _GetSystemTime@4 : PROC ; z stdcall czyli nie trzeba nic dodawac 
extern _malloc : PROC

.code
_aktualna_godzina PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na char 

mov eax,16
push eax
call _malloc ; rejestrujesz pamiec 
add esp,4 ; pole na argumenty _SYSTEMTIME
mov ebx,eax

push eax
call _GetSystemTime@4

; czas w hex
mov ax,[ebx+8]

mov cx,10
mov dx,0

div cx
mov bl,dl
add bl, 30h
mov [esi+1],bl

mov dx,0
div cx
mov bl,dl
add bl, 30h
mov [esi],bl

pop edi
pop esi
pop ebx
pop ebp
ret
_aktualna_godzina ENDP
END