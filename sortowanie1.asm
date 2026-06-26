.686
.model flat

public _sortowanie1

.data 

Liczba dd ?
Wsk1 dd ?
Wsk2 dd ?
Wsk3 dd ?

.code

_sortowanie1 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na pierwszy element tablicy 
mov ecx,[ebp+12] ; n
shl ecx,1 ; 2n
mov Liczba, ecx

xor edi,edi
mov Wsk1,0
mov Wsk2,2
ptl:
	mov edi,Wsk1
	mov Wsk3,edi
	mov eax,[esi][4*edi] ; mniejsza czesc sprawdzanej liczby
	inc edi
	mov edx,[esi][4*edi];starsza czesc sprawdzanej liczby
	inc edi
	cmp edi, Liczba
	je koniec
	mov Wsk1,edi
	ptl1:
		mov edi,Wsk2
		cmp edi, Liczba
		je ptl
		mov ebx,[esi+4*edi] ; mniejsza czesc porownywanej liczby 
		inc edi
		mov ecx,[esi+4*edi] ; starsza czesc porownywanej liczby 
		inc edi
		mov Wsk2,edi
		cmp edx,ecx ; cmp gornych czesci 
		ja Zamiana ; edx > ecx wiec liczba pierwsza wieksza od drugiej = zamiana
		jb ptl1 ; liczba edx < ecx wiec liczba pierwsza mniejsza od drugiej = dalej ptl1
		je dalej ; liczby rowne - sprawdzamy dalej

		Zamiana: ; edx = ecx, eax = ebx

		mov edi,Wsk3 ; edi = Wskaznik na pierwsza liczbe 
		mov [esi+4*edi] ,ebx ;sprawdzana liczba mniejsza czesc - eax
		inc edi
		mov [esi+4*edi] ,ecx ;sprawdzana liczba wieksza czesc - edx

		mov edi,Wsk2 ; Wskaznik na druga liczbe 
		sub edi,2 ; cofam do tej liczby
		mov [esi+4*edi] ,eax ;sprawdzana liczba mniejsza czesc - ebx
		inc edi
		mov [esi+4*edi] ,edx ;sprawdzana liczba wieksza czesc - ecx

		mov edi,Wsk3
		mov Wsk1,edi
		jmp ptl

		dalej:
		cmp eax,ebx ; mniejsze czesci
		ja Zamiana
		jbe ptl1 ; jak jest mniejsze badz rowne to nie wymieniamy 

		
koniec:
mov edi,Liczba
dec edi
mov edx,[esi+edi]
dec edi
mov eax,[esi+edi]

pop edi
pop esi
pop ebx
pop ebp
ret
_sortowanie1 ENDP
END