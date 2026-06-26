.686
.model flat

public _main
extern _ExitProcess@4 : PROC

.code
_main PROC
finit 
; 4ac - b^2
mov eax, 4
push eax
fild dword ptr [esp]
add esp,4
; a
mov eax, 2
push eax
fild dword ptr [esp]
add esp,4
;4a
fmul

;c
mov eax, -15
push eax
fild dword ptr [esp]
add esp,4
;4ac
fmul

;b
mov eax, -1
push eax
fild dword ptr [esp]
add esp,4

;b
mov eax, -1
push eax
fild dword ptr [esp]
add esp,4

;b^2
fmul

fsub st(1),st(0)
fstp st(0)
fldz
fcomi st(0),st(1)

push 0 
call _ExitProcess@4
_main ENDP
END

