.686
.model flat

; z tego co ja rozumiem zadanie masz podana tablice liczb i uint, od ktorego zalezy jak duzy jest malloc space

public _wystapienia 
extern _malloc : PROC

.code
_wystapienia PROC
push ebp
mov ebp,esp
sub esp, 8
push ebx
push esi
push edi

mov edi,[ebp+8] ; wskaznik na tablice
mov eax,[ebp+12] ; uint n 
mov [esp-4],eax
mov [esp-8], dword ptr 5
; 1 bajt na znak wejsciowy - 4 bajty na ilosc wystapien
mov eax,256
lea eax,[eax+4*eax]

push eax
call _malloc 
add esp,4

mov esi,eax ; wskaznik na malloc 
mov ecx,0

mov eax, 0
mov ebx,0
ptl: ; petla ustawienia liczb w malloc 
	mov byte ptr [esi][ebx],cl
	inc ebx
	mov [esi][ebx], eax
	add ebx,4
	inc ecx
	cmp ecx,[ebp+12]
	je dalej
	jmp ptl

dalej:
mov ecx,0
mov ebx,0
dalej1:
movzx eax,byte ptr [edi][ebx] ; liczba z tablicy obszar
mov edx, 5
mul edx
; w eax jest adres, ktory inkrementujesz
mov edx,[esi+eax+1]
inc edx
mov [esi+eax+1],edx
inc ecx
cmp ecx,[ebp+12]
je koniec
inc ebx
jmp dalej1

koniec:
mov eax,esi
add esp,8
pop edi
pop esi
pop ebx
pop ebp
ret
_wystapienia ENDP
END