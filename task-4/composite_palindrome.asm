section .bss
; buffer pentru substringuri
buffer resb 150
; ultima pozitie din buffer a substringului
poz_buffer resd 1
; lungimea maxima gasita
l_max resd 1
; cuvantul cel mai lung gasit pana acum (sa fie palindrom)
cuvant_gasit resb 150
; pastrez adresa alocata dinamic pentru cuvant
adresa_palindrom resd 1

section .text
global check_palindrome
global composite_palindrome
extern malloc

check_palindrome:
; create a new stack frame
enter 0, 0
xor eax, eax
push esi
push edi
push ecx
push edx
push ebx
xor ecx,ecx

; stringu
mov esi,[ebp+8]
; nr caractere
mov edi,[ebp+12]

mov ebx,edi
; poz ultimei litere din cuvant
dec ebx

; poz primei litere din cuvant
mov edx,0

comparare:
; daca parcurgerea din fata o depaseste pe cea din spate
; este palindrom
cmp ebx,edx
jl este

; litere inceput
movzx eax, byte [esi + edx]
; literele finale
movzx ecx, byte [esi + ebx]

; verific daca nu sunt egale
cmp eax,ecx
jne nu_este

inc edx
dec ebx

xor eax,eax
xor ecx,ecx
jmp comparare

nu_este:
; nu e palindrom
mov eax,0
jmp done

este:
; e palindrom
mov eax,1

; salvez in eax 1/0
done:
pop ebx
pop edx
pop ecx
pop edi
pop esi
leave
ret

composite_palindrome:
; create a new stack frame
enter 0, 0
xor eax, eax
push esi
push edi
push edx
push ebx
push ecx
xor esi,esi
xor edi,edi
xor ecx,ecx
xor edx,edx
xor ebx,ebx

; reinitializez variabila unde pastrez cuvantul posibil bun
mov byte [cuvant_gasit],0
; reinitializez numarul de litere din cuvantul gasit
mov dword [l_max],0
; matricea
mov esi,[ebp + 8]
; nr cuvinte
mov edi,[ebp + 12]

xor ecx,ecx
functie:
; resetez bufferul
mov byte [buffer],0
; resetez poz ultimei litere a bufferului
mov byte [poz_buffer],0
inc ecx
; compar ecx (masca de biti) cu 2^15-1
; unde am 1 in masca inseamnca ca iau cuvantul de pe poz bitului din matrice
; si le concatenez pe toate
cmp ecx,32767
jg donef

; indexul bitilor pe care-i verific
mov edx,0

adaug_cuv:
mov ebx,ecx
push ecx
mov ecx,edx
; shiftare la dreapta cu 'edx' pozitii
shr ebx,cl
pop ecx
; verific daca bitu e 1/0
and ebx,1
jnz iau

inc edx
; verific daca am parcurs toti bitii
cmp edx,edi
je verificare
jmp adaug_cuv

iau:
push ecx
push ebx
; iau poz de unde am ramas in buffer
mov ebx,[poz_buffer]
xor ecx,ecx
; pun cuvantul in buffer
mutare_cuv:
push ebx
; iau adresa cuvantului
mov ebx,[esi + 4*edx]
xor eax,eax
; iau caracter
movzx eax, byte [ebx + ecx]
pop ebx
; daca e '\0' am terminat cuvantul
cmp eax,0
je gata_cuv

; pun caracter in buffer
mov byte [buffer + ebx],al
inc ebx
inc ecx
jmp mutare_cuv

; dupa ce termin de pus cuvantul
gata_cuv:
; pun delimitatorul de sir
mov byte [buffer + ebx],0
; updatez poz ultimului caracter
mov [poz_buffer],ebx
pop ebx
pop ecx

inc edx
; daca am terminat toti bitii
cmp edx,edi
je verificare
jmp adaug_cuv

; verific daca e palindrom
verificare:
push dword [poz_buffer]
push buffer
; salvez in eax 1/0
call check_palindrome
; curat stiva
add esp,8
; verific daca e palindrom
cmp eax,1
jne functie

; daca este palindrom
push edx
push ebx
; compar dimensiunea dintre cuvantul pastrat si ce am obtinut acum
mov edx,[poz_buffer]
mov ebx,[l_max]
cmp edx,ebx
; bufferu are cuv mai mic
jl function0
; daca au aceeasi lungime verifica lexical
je verificare_lexico

; cuvantul obtinut e mai lung
; updatez cuv retinut cu cel din buffer 
nou:
mov eax,[poz_buffer]
mov [l_max],eax

xor eax,eax
push ecx
push ebx
xor ecx,ecx

; mut cuvantul
mutare:
cmp ecx,[l_max]
jg gata_mutare
movzx eax, byte [buffer + ecx]
mov byte [cuvant_gasit+ecx],al
inc ecx
jmp mutare

gata_mutare:
pop ebx
pop ecx
pop ebx
pop edx
jmp functie

verificare_lexico:
push eax
push ecx
push edx

xor ecx,ecx
parcurgere:
; iau cate o litera
movzx eax, byte [buffer + ecx]
movzx edx, byte [cuvant_gasit + ecx]

; le compar
cmp eax,edx
; cea din buffer e mai mica, fac schimbarea subsirurilor
jl function1
; cea din buffer e mai mare, nu fac schimbarea
jg function1_2
inc ecx
jmp parcurgere

function1:
pop edx
pop ecx
pop eax
jmp nou

function1_2:
pop edx
pop ecx
pop eax

function0:
pop ebx
pop edx
jmp functie

donef:
; aloc dinamic
push dword [l_max]
call malloc
; curat stiva
add esp,4

xor ebx,ebx
xor edx,edx
xor ecx,ecx
; fac mutarea cuvantului obtinut la adresa pe care am alocat-o (eax)
mutare2_0:
cmp ecx,[l_max]
jg gata
movzx ebx, byte [cuvant_gasit + ecx]
mov [eax + ecx], bl
inc ecx
jmp mutare2_0

gata:
pop ecx
pop ebx
pop edx
pop edi
pop esi
leave
ret

