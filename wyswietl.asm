.686
.model flat

public _wyswietl
extern _MessageBoxA@16 : PROC

.code
_wyswietl PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tablice
xor edi,edi
xor ecx,ecx

ptl:
mov al,[esi][ecx]
cmp al,0
je dalej 
inc ecx
jmp ptl

dalej: ; mamy w ecx ilosc znakow
mov edi,ecx
inc edi
shl edi,1
dalej1:
mov al,[esi][ecx]
mov ah,20h
push ax
dec ecx
cmp ecx,-1
je koniec
jmp dalej1

koniec:
mov eax,esp
push dword ptr 0
push dword ptr 0
push eax
push dword ptr 0
call _MessageBoxA@16

add esp,edi

mov eax,edi

pop edi
pop esi
pop ebx
pop ebp
ret
_wyswietl ENDP
END