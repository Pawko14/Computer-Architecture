.686
.model flat

public _szyfruj

.code 
_szyfruj PROC
push ebp
mov ebp, esp
push ebx
push esi
push edi

; pierwszy element tablicy
mov ebx, [ebp+8]
;indeks
mov edi, 0
; szyfr
mov edx,52525252H

ptl:
mov eax,0
mov al, [ebx][edi]
cmp al,0
je koniec
xor al,dl
mov [ebx][edi],al
jmp konwersja


konwersja:
mov ecx,0
bt edx,30
jnc x
inc cl
x:
bt edx,31
jnc y 
inc cl
y:
shl edx,1
bt ecx,0
jnc Zero
inc edx
Zero:
inc edi
jmp ptl

koniec:

pop edi
pop esi
pop ebx
pop ebp
ret
_szyfruj ENDP
END