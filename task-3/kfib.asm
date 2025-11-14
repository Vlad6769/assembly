section .text
global kfib

; const int fib(int n, int K);
kfib:
; create a new stack frame
enter 0, 0
xor eax, eax
push ebx
push ecx
push edx
push esi
push edi

; n
mov edi,[ebp+8]
; K
mov esi,[ebp+12]

; daca n<k
cmp edi,esi
jl zero
; daca n=k
cmp edi,esi
je one

; suma noastra
mov ecx,0
; index
mov ebx,1

recursiv:
push ecx
mov edx,edi
; n-ul pe care trebuie sa-l calculez
sub edx,ebx
push esi
push edx
; returneaza val in eax
call kfib
; curatam stiva
add esp,8
pop ecx

; adaug la suma
add ecx,eax

; verific daca indexul este k
; atunci se termina de adunat termeni
cmp ebx,esi
je done_s

inc ebx
jmp recursiv

done_s:
; salvez rezultatul in eax
mov eax,ecx
jmp done

one:
; va returna 1
mov eax,1
jmp done

zero:
; va returna 0
mov eax,0

done:
pop edi
pop esi
pop edx
pop ecx
pop ebx
leave
ret

