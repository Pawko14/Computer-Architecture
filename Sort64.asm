.686
.model flat

public _sort

.data
n dd ?
n1 dd ?
SortEDI dd ?
.code

_sort PROC
push ebp 
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8]; pointer na tablice
mov edi,[ebp+12];n

shl edi,1 ; 2n+1
inc edi
mov n, edi
sub edi, 1
mov n1,edi ; 2n

mov edi,0 ; potrzebuje iteratora

sort:

mov eax,[esi+4*edi]
inc edi
mov edx,[esi+4*edi] ; wieksza czesc, rozumiem ze teraz jest EDX:EAX
inc edi
mov ebx,n1
cmp edi,ebx ; czy nie doszlismy do konca 
je koniec
mov SortEDI, edi
dec edi

sort1:
mov ebx, n
cmp ebx,edi
je K1P ; Koniec obiegu petli

inc edi

mov ebx,[esi+4*edi]
inc edi
mov ecx,[esi+4*edi] ; ECX:EBX


cmp edx,ecx ; liczba jest wieksza niz sprawdzana - wymien
ja Wymien 
cmp edx,ecx
jb sort1 ; liczba jest mniejsza - sprawdzaj dalej
cmp edx,ecx
je GoraRowna ; EDX == ECX

GoraRowna:
cmp eax,ebx
ja Wymien ; liczba wieksza - wymien
cmp eax,ebx
jbe sort1 ; liczba mniejsza albo rowna - sprawdzaj dalej

Wymien:
push edi

mov [esi+4*edi],edx
dec edi
mov [esi+4*edi],eax

mov edi, sortEDI
dec edi
mov [esi+4*edi],ecx
dec edi
mov [esi+4*edi],ebx

pop edi
jmp sort1

K1P:
mov edi, SortEDI
jmp sort

koniec:	
mov edi,n1
dec edi
mov edx,[esi+4*edi]
dec edi
mov eax,[esi+4*edi]

pop edi
pop esi
pop ebx
pop ebp
ret
_sort ENDP
END