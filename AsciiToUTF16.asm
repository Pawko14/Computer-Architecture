.686
.model flat

public _ASCIIToUTF16
extern _malloc : PROC

.code
_ASCIIToUTF16 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; tab
mov ebx,[ebp+12] ; n

mov ecx,ebx
inc ecx ; zero na koncu
shl ecx,1 ; miejsce do malloc 

push ecx
call _malloc
add esp,4 ; C wiec trzeba sie tym zajac ; w eax jest wskaznik na tabele 

mov edi,eax
mov edx,0
mov eax,0
;jest LE wiec najpierw liczba potem bajt z zerami 
; char 1 bajt 
ptl:
cmp edx,ebx
je koniec 
mov cl,[esi][edx]
inc edx
mov [edi][eax],cl
inc eax
mov [edi][eax],byte ptr 00h
inc eax
jmp ptl

koniec:
mov [edi][eax],byte ptr 00h
inc eax
mov [edi][eax],byte ptr 00h

mov eax,edi

pop edi
pop esi
pop ebx
pop ebp
ret
_ASCIIToUTF16 ENDP
END