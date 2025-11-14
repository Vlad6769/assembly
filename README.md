Nume: Nastase Vlad
Grupa: 313CC
Timp de lucru: 14h

1) Task1 - Sortari

In acest task am cautat elementul 1 din lista si ii salvez adresa. Apoi caut in lista elementul urmator (2 apoi 3 apoi 4 etc) pana termin toate cele n elemente. La final salvez adresa nodului 1 in eax.

2) Task2 - Operatii

In acest task se afla 2 functii: sort si get_words. Vom incepe intai cu functia get_words care are ca scop extragerea cuvintelor dintr-un string intr-o matrice. La fiecare litera verific daca e delimitator de cuvant ( ,.\n) pentru a stii cand obtin un cuvant. Pentru cuvinte le parcurg cu 2 indexi, unul care sta la prima litera si celalalt cu care-l parcurg. Matricea va fi un vector de adrese.
Acum pentru functia sort apelam qsort-ul din C, dar pentru acesta mai e nevoie de functia compare care compara 2 elemente si returneaza 1/0/-1. In aceasta trebuie ca elementele sa fie dereferentiate de 2 ori pentru a obtine cuvintele. Intai verific lungimea si apoi doar daca sunt egale campar litera cu litera si le sortez crescator.

3) Task3 - KFib

In acest task am realizat o functie recursiva pentru a afla al n-lea termen dintr-un sir fibonacci custom. Primul pas e sa verific daca n'<'k (returneaza 0) sau n=k (returneaza 1). Altfel trebuie sa il calculez recursiv dupa formula data.

4) Task4 - Composite Palindrome

In acest task se afla 2 functii: check_palindrome si composite_palindrome. Vom incepe cu check_palindrome care verifica daca un cuvant este palindrom (1/0). Pentru realizarea acesteia, am luat poz ultimei litere si primei litere si am comparat literele de pe acele pozitii, apropiindu-ma de mijloc din ambele capete. Daca 2 vor fi diferite nu e palindrom, altfel este.
Acum pentru functia composite_palindrome vom utiliza o metoda folosind o masca de biti adica practic trebuie sa merg cu un contor de la 0 la 2^n-1 inclusiv (n = numarul de cuvinte din vector) pentru a lua in calcul toate combinatiile posibile. Pentru fiecare combinatie voi verifica ce bit este 1 adica ce cuvant voi lua pentru verificare (pentru mai multi biti 1 concatenez cuvintele). Voi salva cuvantul de pe poz bitului 1 din vector intr-un buffer pentru care calculez ultima poz utilizata pentru a stii unde pun urmatorul cuvant. Dupa ce am pus toate cuvintele verific daca e palindrom cu functia "palindrome check" daca este palindrome, atunci compar dimensiunea acestui cuvant cu variabila "cuvant_gasit" unde pastrez cel mai potrivit cuvant gasit pana acum. Daca lungimile celor 2 cuvinte sunt la fel, compar lexical care e mai mare si il pastrez in "cuvant_gasit" si salvez lungimea. Dupa ce am terminat toate combinatiile, aloc dinamic apeland malloc dimensiunea acestuia si apoi voi pune la acea adresa cuvantul obtinut (in eax).