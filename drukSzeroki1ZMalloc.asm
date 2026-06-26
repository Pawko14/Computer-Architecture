.686
.model flat

public _drukSzeroki1ZMalloc
extern __write : PROC
extern _malloc : PROC

.code
_drukSzeroki1ZMalloc PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov esi,[ebp+8] ; wskaznik na tablice
mov ebx,[ebp+12] ; n 
shl ebx,1 ; 2n

push ebx
call _malloc ;rezerwujesz 2n miejsca
add esp,4 ; bo C

mov edi,eax ; w edi wskaznik na tablice z malloc 
mov ecx,[ebp+12] ; ecx = n
mov ebx,0 ; iterator

ptl:
mov al,[esi][ebx] ; w al znak 
mov [edi][2*ebx],al ; 
mov al,' '
mov [edi][2*ebx+1],al
inc ebx
cmp ebx,ecx
je koniec
jmp ptl

koniec:
mov ebx,[ebp+12] ; raczej juz bylo patrzac na wyzsze operacje ale no dla pewnosci
shl ebx,1

push ebx 
push edi
push dword ptr 1
call __write
add esp,12 ; bo C

mov eax,ebx

pop edi
pop esi
pop ebx
pop ebp
ret
_drukSzeroki1ZMalloc ENDP
END