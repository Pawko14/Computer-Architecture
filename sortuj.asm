.686
.model flat

public _sortuj

.data
N dd ?
Wsk dd ?

.code
_sortuj PROC
push ebp
mov ebp,esp
sub esp,8
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tablice
mov ecx,[ebp+12] ; n
mov [ebp-8],ecx
mov edi,-1
mov [ebp-4],edi
pierwszyFor: ; no to tak, pierwsza liczba edx:eax druga liczba ebx:ecx
mov edi,[ebp-4]
inc edi
cmp edi, [ebp-8]
jae koniec
mov eax, [esi][8*edi] ; mlodsza czesc liczby
mov edx,[esi][8*edi+4] ; starsza czesc liczby
mov [ebp-4],edi
	drugiFor:
	inc edi
	cmp edi,[ebp-8]
	jge pierwszyFor
	mov ebx,[esi+8*edi+4] ; starsza czesc drugiej liczby
	mov ecx,[esi+8*edi] ; mlodsza czesc drugiej liczby
	cmp edx,ebx 
	jg zamien 
	jl drugiFor

	cmp eax,ecx
	ja zamien
	jbe drugiFor


zamien:
mov [esi+8*edi+4],edx
mov [esi+8*edi],eax
push edi
mov edi,[ebp-4]
mov [esi+8*edi+4],ebx
mov [esi+8*edi],ecx

mov edx,ebx
mov eax,ecx
pop edi ; dalej masz wtedy do drugiego fora wskaznik
jmp drugiFor


koniec:

add esp,8
pop edi
pop esi
pop ebx
pop ebp
ret
_sortuj ENDP
END