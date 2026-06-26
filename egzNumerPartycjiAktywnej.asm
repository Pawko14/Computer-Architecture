.686
.model flat

public _NumerPartycjiAktywnej 

.code
_NumerPartycjiAktywnej PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na MBR tablice
;teraz teorytycznie jezeli dodam do esi 1BEH to bede na miejscu tej tablicy z partycjami 
add esi,1beh ; wskazuje na pierwszy bajt, ktory jest potrzebny
; i teraz trzeba zrobic petle, ktora dopoki nie znajdzie 1 na tym polu potrzebnym (albo wykona sie 4 razy) to to szuka tej 1
mov ecx,0
ptl:
	mov al, [esi] 
	cmp al,80h
	je koniec
	inc ecx
	cmp ecx,4
	je koniec
	add esi,16
	jmp ptl


koniec:
mov eax,ecx ; wynik w eax

pop edi
pop esi
pop ebx
pop ebp
ret
_NumerPartycjiAktywnej ENDP
END