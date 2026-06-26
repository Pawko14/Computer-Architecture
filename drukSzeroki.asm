.686
.model flat

public _drukSzeroki
extern __write : PROC

.code
_drukSzeroki PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8]
mov ebx,[ebp+12]
mov edi, esp
mov ecx,ebx
dec ecx 

ptl:
mov ah, [esi][ecx]
mov al, ' '
push ax
dec ecx
cmp ecx,-1
je koniec 
jmp ptl

koniec:
shl ebx,1
mov edi,esp

push ebx
push edi
push dword ptr 1
call __write
add esp,12

add esp,ebx

mov eax,ebx


pop edi
pop esi
pop ebx
pop ebp
ret
_drukSzeroki ENDP
END