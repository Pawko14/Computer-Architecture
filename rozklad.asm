.686
.model flat

public _rozklad
extern _malloc : PROC

.code
_rozklad PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tablice
mov ecx,[ebp+12] ; n 
;16 * 4 - liczba wynikow 
push dword ptr 64
call _malloc 
add esp,4
mov edi,0

mov ecx,[ebp+12] ; n 
ptl:

mov dword ptr [eax][4*edi],0 ; w eax jest wskaznik na malloc tablice
inc edi
cmp edi,16
je dalej
jmp ptl

dalej:
mov edi,0
mov ebx,0

ptl1:
mov edx,[esi][8*edi] ; wystarczy dolna czesc do sprawdzania podzielnosci przez 16 - 4 ostatnich bity 0 
and edx, 0000000FH
add [eax][4*edx],dword ptr 1
inc edi
cmp edi,ecx
je koniec 
jmp ptl1

koniec: ; w eax jest wskaznik na tablice z _malloc

pop edi
pop esi
pop ebx
pop ebp
ret
_rozklad ENDP
END