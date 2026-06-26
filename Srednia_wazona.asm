.686
.model flat
public _avg_wg
.data
liczba dd 0.0

.code
_avg_wg PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi
finit

mov ebx,0 ; iterator
mov edx,0 ;czy pierwszy czy nastepny element
mov ecx,[ebp+8] ;n
mov esi,[ebp+12] ;tablica
mov edi,[ebp+16] ;wagi

ptl:
mov eax,[esi+4*ebx]
push eax
fld dword ptr [esp]
add esp,4
mov eax,[edi+4*ebx]
push eax
fld dword ptr [esp];waga dwa razy. Raz do liczby koncowej raz do mnozenia
fld dword ptr [esp]
add esp,4
fld dword ptr liczba 
fadd 
fstp dword ptr liczba 
fmul
cmp edx,0
je zero
fadd 
jmp KonP

zero:
mov edx,1
jmp KonP

KonP:
inc ebx
cmp ebx,ecx
je koniec 
jmp ptl

koniec:
fld dword ptr liczba 
fdiv

pop edi
pop esi
pop ebx
pop ebp
ret
_avg_wg ENDP
END