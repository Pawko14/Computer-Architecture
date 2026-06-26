.686
.model flat

public _zamien_na_base12
extern _malloc : PROC

.data
dwanascie dd 12

.code
_zamien_na_base12 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8] ; liczba 
mov ebx,12

xor ecx,ecx

ptl:
cmp eax,0
je dalej
inc ecx
mov edx,0
div ebx
jmp ptl

dalej:
inc ecx ; zero 
shl ecx,2 ; dwa bajty na kazda liczbe 

push ecx
call _malloc 
add esp,4

mov esi,eax ; wskaznik na nowa tablice 

mov eax,[ebp+8]
xor edi,edi

ptl1:
cmp eax,0
je koniec
mov edx, 0
div ebx
cmp dx,9
ja dodaj
add dx,30h
kontynuacja:
mov [esi][2*edi], dx ; 16 bit 
inc edi
jmp ptl1

dodaj:
add dx,2180h
jmp kontynuacja

koniec:
mov dx,0
mov [esi][2*edi], dx

mov eax,esi

pop edi
pop esi
pop ebx
pop ebp
ret
_zamien_na_base12 ENDP
END