.686
.model flat

public _Konwersja

.code
_Konwersja PROC

mov esi,80000000H
mov ecx,0
mov edx,0
mov eax, esi
btr eax,31
jc ujemna
back:
shr eax, 23;sam wykladnik

sub al,127
add ax,1023

shr edx,20;32+20 mantysa double, czyli ja usuwamy aby dodac
add edx,eax
shl edx,20

mov ebx,esi
shr ebx,3 ; usuwamy te 3 bity ktore sie nie zmieszcza w tym rejestrze; 1+11= 12 i mamy 23 = 35 
shl ebx,12; usuwamy BZ i W
shr ebx,3
add edx,ebx

mov ebx,esi
bt ebx,2
jnc dalej
bts ecx,31
dalej:
bt ebx,1
jnc dalej1
bts ecx,30
dalej1:
bt ebx,0
jnc dalej2
bts ecx,29
dalej2:
mov [edi],edx
mov [edi+4],ecx
jmp koniec
ujemna:
mov edx,80000000H
jmp back
koniec:

_Konwersja ENDP
END