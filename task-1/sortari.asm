section .text
global sort

;   struct node {
;    int val;
;    struct node* next;
;   };
struc node
    .val resd 1
    .next resd 1
endstruc

;; struct node* sort(int n, struct node* node);
;   The function will link the nodes in the array
;   in ascending order and will return the address
;   of the new found head of the list
; @params:
;   n -> the number of nodes in the array
;   node -> a pointer to the beginning in the array
;   @returns:
;   the address of the head of the sorted list
sort:
    ; create a new stack frame
enter 0, 0
xor eax, eax
xor ecx,ecx
    ; numar elemente
mov ecx,[ebp + 8]
    ; adresa primului element din lista
mov edi,[ebp + 12]

push ecx

cautare_val_minima:
dec ecx
xor edx,edx
    ; caut primu elem din lista (1)
mov edx,[edi + ecx*8 + node.val]
    ; verific daca val e 1
cmp edx,1
jne cautare_val_minima
    ; salvez adresa primului element
lea esi,[edi + ecx * 8]
pop ecx

    ; salvez "head-ul" listei pe stiva
push esi
push ecx
inc edx

cautare:
dec ecx
    ; daca am parcurs tot vectorul
cmp ecx,0
jl done
    ; acelasi lucru ca la "cautare_val_minima"
    ; ce trebuie legate de nodul anterior care se afla in esi
mov eax,[edi + ecx*8 + node.val]
cmp eax,edx
jne cautare
xor ebx,ebx
    ; aici fac legatura dintre noduri
lea ebx, [edi + ecx*8]
mov [esi + node.next],ebx
    ; aici modific adresa curenta
lea esi,[edi + ecx*8]
inc edx
pop ecx
push ecx
jmp cautare

done:
pop ecx
pop eax

leave
ret
