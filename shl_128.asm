.686
.model flat

public _shl_128
public _mul_24
.code
_shl_128 PROC
push ebp
mov ebp,esp
sub esp,0
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na liczbe 128 bit
mov edi,[ebp+12] ; liczba ile razy shl

mov eax,[esi]
mov ebx,[esi+4]
mov ecx,[esi+8]
mov edx,[esi+12] ; edx:ecx:ebx:eax

ptl:
	cmp edi,0 
	je koniec
	shl eax,1
	rcl ebx,1
	rcl ecx,1
	rcl edx,1
	dec edi
	jmp ptl

koniec:

mov [esi],eax
mov [esi+4],ebx
mov [esi+8],ecx
mov [esi+12],edx

add esp,0
pop edi
pop esi
pop ebx 
pop ebp
ret
_shl_128 ENDP

_mul_24 PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wsk na 128
mov edi,[ebp+12]
mov ecx,0
ptl1:
	mov eax,[esi+4*ecx]
	mov [edi+4*ecx],eax
	inc ecx
	cmp ecx,4
	je dalej
	jmp ptl1

push dword ptr 3
push edi
call _shl_128
add esp,8
; w edi mamy teraz liczbe * 8 i jeszcze trzeba ja popmnozyc razy 3
mov eax,[edi] ; mniejsza czesc 
mov ebx,3
mul ebx 

mov [edi],eax

mov eax,[edi+4]
mov ecx,edx
mul ebx
add eax,ecx
mov [edi+4],eax

mov eax,[edi+8]
mov ecx,edx
mul ebx
add eax,ecx
mov [edi+8],eax

mov eax,[edi+12]
mov ecx,edx
mul ebx
add eax,ecx
mov [edi+12],eax

pop edi
pop esi
pop ebx
pop ebp
ret
_mul_24 ENDP
END