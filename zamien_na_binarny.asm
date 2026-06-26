.686
.model flat

public _zamien_na_binarny

extern _malloc :PROC
.code
_zamien_na_binarny PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tablice wchar , jest tu podana liczba, ktora trzeba zamienic na 32 bitowego unsigned inta i dac w eax
mov eax,0
mov ebx,12 ; mnoznik
mov edi,0

ptl:
xor ecx,ecx
mov cx,[esi][2*edi] ; znak 
cmp cx,0
je koniec ; sprawdzasz czy nie koniec jak tak to wychodzisz

mov edx,0
mul ebx ; mnozysz razy 12

cmp cx,39h ; 0-9
ja Wieksza ; 10-11
sub cx,30h
jmp Dalej

Dalej: ; mamy tutaj liczbe zwykla, czyli od 0 do 11 
add eax,ecx
inc edi
jmp ptl

Wieksza:
and cx, 000FH
jmp Dalej

koniec: ; wynik powinien byc w eax

pop edi
pop esi
pop ebx
pop ebp
ret
_zamien_na_binarny ENDP
END