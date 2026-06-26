.686
.model flat

public _wypelnijTabliceKodowa
extern _malloc : PROC

.data 
tablica_kodowa dd ?
liczba_wierszy dd 0

.code
_wypelnijTabliceKodowa PROC
push ebp
mov ebp,esp
sub esp,4
push ebx
push esi
push edi

mov edx,1 ; wskazuje na alfabet docelowy liczby 

mov eax,768
push eax 
call _malloc 
add esp,4

mov tablica_kodowa,eax

mov eax,0
ptl:
mov edx,OFFSET tablica_kodowa
mov byte ptr [edx][eax],0
inc eax
cmp eax,768
je dalej
jmp ptl

dalej:

mov esi,[ebp+8] ; wskaznik na nodea 
;; no to tak - pierwsze 4 bajty to wskaznik na left, drugie 4 na nodea right i trzecie 4 na znak
; schodzimy rekurencja az znajdziemy nodea, ktory ma 0 dzieci

mov edi,[esi]
cmp edi, -1
jne Rekurencja

add edi, 8
mov al,byte ptr [edi]

dec edx
mov edi,OFFSET tablica_kodowa
mov byte ptr[edi+edx],al
inc edx
jmp koniec

Rekurencja:

;; TO JEST LICZBA BITOW - ALFABET PO KOLEI 
mov esi,OFFSET tablica_kodowa
add esi,edx ; to pokazuje na alfabet 
mov al,byte ptr [esi]

shl al,1
mov byte ptr[esi],al

;; TO JEST INKREMENTACJA LICZBY BITOW
mov esi,OFFSET tablica_kodowa
add esi,edx
inc esi
mov al,byte ptr[esi]
inc al
mov byte ptr[esi],al

push edi
call _pom
add esp,4 


add edx,3
mov esi,OFFSET tablica_kodowa
add esi,edx ; to pokazuje na alfabet 
mov al,byte ptr [esi]

add al,1
shl al,1
mov byte ptr[esi],al


add edi,4
push edi
call _pom
add esp,4

koniec:

add esp,4
pop edi
pop esi
pop ebx
pop ebp
ret
_wypelnijTabliceKodowa ENDP


;; POMOCNICZA 


_pom PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8]

mov esi,[esi]
cmp esi,-1
jne Rekurencja

add esi, 8
dec edx
mov al,byte ptr [esi]
mov byte ptr [edx],al
inc edx
jmp koniec

Rekurencja:

	mov eax,OFFSET tablica_kodowa
	add eax,edx ; to pokazuje na alfabet 
	mov al,byte ptr [eax]

	shl al,1
	mov byte ptr[eax],al
	add edx ,3 
	push edi
	call _pom
	add esp,4
	; cos tu zrobic ale jeszcze nie wiem co 

	add edx,3
	mov eax,OFFSET tablica_kodowa
	add eax,edx ; to pokazuje na alfabet 
	mov al,byte ptr [eax]

	add al,1
	shl al,1
	mov byte ptr[eax],al

	add edi,4
	push edi
	call _pom
	add esp,4 

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_pom ENDP

END