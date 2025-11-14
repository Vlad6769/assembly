section .bss
; numarul de cuvinte
n resd 1

section .text
global sort
global get_words
global compare
extern qsort
;; sort(char **words, int number_of_words, int size)
;  functia va trebui sa apeleze qsort pentru soratrea cuvintelor
;  dupa lungime si apoi lexicografix
sort:
    ; create a new stack frame
enter 0, 0
xor eax, eax
xor edx,edx

; matricea ce cuvinte
mov esi,[ebp+8]
; numar de cuvinte
mov ecx,[ebp+12]
; size-ul unui cuvant
mov edi,[ebp+16]

push dword compare
push edi
push ecx
push esi
call qsort
; eliberam stiva
add esp,16

leave
ret

;; get_words(char *s, char **words, int number_of_words)
;  separa stringul s in cuvinte si salveaza cuvintele in words
;  number_of_words reprezinta numarul de cuvinte
get_words:
    ; create a new stack frame
enter 0, 0

xor ecx,ecx
xor ebx,ebx
xor edx,edx
xor eax,eax
; stringul *s
mov esi,[ebp+8]
; matricea **words
mov edi,[ebp+12]
; numarul de cuvinte
mov ecx,[ebp+16]

mov [n],ecx
; folosesc ecx pentru indexul cuvintelor
mov ecx,0

parcurgere:
cmp ecx,[n]
je done
; verific daca e spatiu
cmp byte [esi + ebx],' '
je modific
; verific daca e '.'
cmp byte [esi + ebx],'.'
je modific
; verific daca e ','
cmp byte [esi + ebx],','
je modific
; verific daca e car '\0'
cmp byte [esi + ebx],0
je done

cmp ebx,edx
jne continuare

; iau adresa de inceput a unui cuvant
lea eax,[esi + edx]
; pun adresa pe linia 'ecx' din matrice
mov [edi + ecx*4],eax

continuare:
inc ebx
jmp parcurgere

modific:
cmp ebx,edx
jne finisation

reindexare:
mov edx,ebx
inc edx
inc ebx
jmp parcurgere

finisation:
; pun delimitator de sir in la sf cuv din string
mov byte [esi + ebx],0
inc ecx
jmp reindexare

done:
; pun delimitator de sir in la sf cuv din string
mov byte [esi + ebx],0

leave
ret

;; compare(const void * a, const void * b)
compare:
; create a new stack frame
enter 0, 0
xor eax,eax
xor ecx,ecx

push esi
push edi
push edx
push ebx
push ecx

; primul cuvant
mov ebx,[ebp+8]
; al doilea cuvant
mov edx,[ebp+12]

mov ebx,[ebx]
mov edx,[edx]

verif:
movzx eax, byte [ebx]
movzx ecx, byte [edx]

; daca primul cuvant s-a terminat
cmp eax,0
je out1
; daca al doilea cuvant s-a terminat
cmp ecx,0
je primu_mai_mare
inc ebx
inc edx
jmp verif

out1:
; primu s-a terminat si verific daca s-a terminat si al doilea
cmp ecx,0
je ac_lung
jmp al_doilea_mai_mare

al_doilea_mai_mare:
xor eax,eax
; daca al doilea cuv e mai mare
mov eax,-1
jmp donec

primu_mai_mare:
xor eax,eax
; daca primul cuv e mai mare
mov eax,1
jmp donec

ac_lung:
; iau iar primul cuvant
mov ebx,[ebp+8]
; al doilea
mov edx,[ebp+12]

; dereferentiez adresele
mov ebx,[ebx]
mov edx,[edx]

xor eax,eax
xor ecx,ecx

; aici fac acelasi lucru
; stiu ca trebuie sa fie o diferenta
; au aceeasi lungime
l0p:
movzx eax, byte [ebx]
movzx ecx, byte [edx]
cmp eax,ecx
jl al_doilea_mai_mare
cmp eax,ecx
jg primu_mai_mare
inc ebx
inc edx
jmp l0p

donec:
pop ecx
pop ebx
pop edx
pop edi
pop esi
leave
ret