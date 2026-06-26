.686
.model flat

public _floatRazyFloat

.code
_floatRazyFloat PROC
push ebp
mov ebp,esp
push ebx
push esi
push edi

mov eax,[ebp+8];f1
mov ebx,[ebp+12];f2

mov esi,eax
mov edi,ebx
;float - 1 BZ , 8 BW , 23 BM ; dodatnia wiec BZ = 0 

shr esi,23
shr edi,23

sub esi,127
sub edi,127

add esi,edi ; w esi suma wykladnikow 


and eax,007fffffH
and ebx,007fffffH ; same mantysy
or eax, 00800000h
or ebx, 00800000h

mov edx,0

mul ebx ; mamy w edx:eax jakis mlyn - chyba trzeba po prostu wziac 23 starsze bity z edx 
;mnozysz w tym miejscu po 24 bity, wiec wynik moze bycc 48 bit
; 47 bit - 1 to 2.xxx 46 bit - 1 to 1.xx

mov ecx,14
btr edx,15
jc WP1
back:
shr edx,1
rcr eax,1
dec ecx
cmp ecx,0
je koniec
jmp back

WP1:
inc esi
mov ecx,15
jmp back

koniec:
bts eax, 31 ; kasowanie 1 niejawnej
shr eax,8
add esi, 127
shl esi,23
or eax,esi

push eax
fld dword ptr [esp]
add esp,4 

pop edi
pop esi
pop ebx
pop ebp
ret
_floatRazyFloat ENDP
END