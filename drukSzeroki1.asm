.686
.model flat

public _drukSzeroki1
extern __write : PROC

.code
_drukSzeroki1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8]; wskaznik na tablice
mov ebx,[ebp+12] ; ilosc elementow

; jezeli wiemy ile jest elementow to wystarczy, ze bedziemy leciec od konca i dodawac te elementy na stos 
dec ebx ; jezeli jest 5 elementow to lecimy od 4 do 0

ptl:
mov al,[esi][ebx]
mov ah,' '
push ax
dec ebx
cmp ebx,-1
je koniec
jmp ptl

koniec:
mov ebx,[ebp+12] ; ilosc elementow
shl ebx,1 ; razy 2
mov edi, esp

push ebx
push edi
push dword ptr 1
call __write
add esp,12 ; bo C 

add esp, ebx ; ilosc elementow razy 2

pop edi
pop esi
pop ebx
pop ebp
ret
_drukSzeroki1 ENDP
END