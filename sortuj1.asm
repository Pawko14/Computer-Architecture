.686
.model flat

public _sortuj1

.code
_sortuj1 PROC
push ebp
mov ebp,esp
sub esp,8
push ebx
push edi
push esi

mov esi,[ebp+8] ; wskaznik na tab
mov eax,[ebp+12] ; n

mov ebx,5
mul ebx
mov [ebp-8], eax ; ilosc bajtow tablicy 

mov edi,-5

ptl:
	add edi,5
	cmp edi,[ebp-8]
	jae koniec
	mov al,byte ptr [esi][edi]
	mov ecx,[esi+edi+1]
	mov [ebp-4],edi
	ptl1:
		add edi,5	
		cmp edi,[ebp-8]
		jae rowne
		mov ah, byte ptr[esi][edi]
		mov ebx,dword ptr [esi+edi+1]
		cmp ecx,ebx
		jg zamien
		jle ptl1

zamien:
mov byte ptr [esi][edi],al
mov dword ptr [esi+edi+1], ecx

mov edi,[ebp-4]
mov byte ptr [esi][edi],ah
mov dword ptr [esi+edi+1],ebx

mov al,ah
mov ecx,ebx
jmp ptl1

rowne:
mov edi,[ebp-4]
jmp ptl

koniec:
add esp,8
pop esi
pop edi
pop ebx
pop ebp
ret
_sortuj1 ENDP
END