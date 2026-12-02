
% ==================================================
% PROIECT: ARBORE GENEALOGIC
% Limbaj: Prolog
% Descriere: Identificarea relatiilor de familie
% ==================================================


% ==================================================
% 1. FAPTE - PERSOANE
% ==================================================

% Barbati
barbat(mihai).
barbat(dan).
barbat(ion).
barbat(alex).
barbat(vasile).
barbat(george).
barbat(andrei).
barbat(nicu).
barbat(paul).
barbat(razvan).

% Femei
femeie(ana).
femeie(maria).
femeie(gina).
femeie(elena).
femeie(sofia).
femeie(lili).
femeie(irina).


% ==================================================
% 2. FAPTE - RELATII DE PARENTALITATE
% parinte(Parinte, Copil)
% ==================================================

parinte(mihai, dan).
parinte(ana, dan).

parinte(dan, gina).
parinte(elena, gina).

parinte(ion, maria).
parinte(sofia, maria).

parinte(gina, alex).
parinte(vasile, alex).

parinte(gina, paul).
parinte(vasile, paul).

parinte(lili, andrei).
parinte(george, andrei).

parinte(maria, irina).
parinte(nicu, irina).

parinte(dan, razvan).


% ==================================================
% 3. FAPTE - CASATORIE
% ==================================================

casatorit(mihai, ana).
casatorit(dan, elena).
casatorit(ion, sofia).
casatorit(gina, vasile).
casatorit(lili, george).
casatorit(maria, nicu).


% ==================================================
% 4. RELATII DE BAZA
% ==================================================

% Identificarea tatalui
tata(X, Y) :-
    barbat(X),
    parinte(X, Y).

% Identificarea mamei
mama(X, Y) :-
    femeie(X),
    parinte(X, Y).

% Identificarea fiului
fiu(X, Y) :-
    barbat(X),
    parinte(Y, X).

% Identificarea fiicei
fiica(X, Y) :-
    femeie(X),
    parinte(Y, X).


% ==================================================
% 5. BUNICI SI NEPOTI
% ==================================================

% Bunic
bunic(X, Y) :-
    barbat(X),
    parinte(X, Z),
    parinte(Z, Y).

% Bunica
bunica(X, Y) :-
    femeie(X),
    parinte(X, Z),
    parinte(Z, Y).

% Nepot
nepot(X, Y) :-
    barbat(X),
    parinte(Z, X),
    parinte(Y, Z).

% Nepoata
nepoata(X, Y) :-
    femeie(X),
    parinte(Z, X),
    parinte(Y, Z).


% ==================================================
% 6. FRATI SI SURORI
% ==================================================

% Relatia generala de fratie.
% Doua persoane sunt frati daca au cel putin un parinte comun.

frati(X, Y) :-
    dif(X, Y),
    once((
        parinte(P, X),
        parinte(P, Y)
    )).

% Frate
frate(X, Y) :-
    barbat(X),
    frati(X, Y).

% Sora
sora(X, Y) :-
    femeie(X),
    frati(X, Y).

% Frati buni: au ambii parinti comuni
frati_buni(X, Y) :-
    dif(X, Y),
    setof(P, parinte(P, X), ParintiX),
    setof(P, parinte(P, Y), ParintiY),
    ParintiX = ParintiY,
    length(ParintiX, N),
    N >= 2.


% ==================================================
% 7. UNCHI SI MATUSE
% ==================================================

% Unchi
unchi(X, Y) :-
    barbat(X),
    frati(X, Z),
    parinte(Z, Y).

% Matusa
matusa(X, Y) :-
    femeie(X),
    frati(X, Z),
    parinte(Z, Y).


% ==================================================
% 8. VERI
% ==================================================

% Doua persoane sunt veri daca parintii lor
% sunt frati sau surori.

veri(X, Y) :-
    dif(X, Y),
    parinte(A, X),
    parinte(B, Y),
    frati(A, B).


% ==================================================
% 9. STRABUNICI
% ==================================================

strabunic(X, Y) :-
    barbat(X),
    parinte(X, A),
    parinte(A, B),
    parinte(B, Y).

strabunica(X, Y) :-
    femeie(X),
    parinte(X, A),
    parinte(A, B),
    parinte(B, Y).


% ==================================================
% 10. CASATORIE
% ==================================================

% Relatia este verificata in ambele sensuri.

sot(X, Y) :-
    barbat(X),
    casatorit(X, Y).

sot(X, Y) :-
    barbat(X),
    casatorit(Y, X).

sotie(X, Y) :-
    femeie(X),
    casatorit(X, Y).

sotie(X, Y) :-
    femeie(X),
    casatorit(Y, X).


% ==================================================
% 11. STRAMOSI SI DESCENDENTI
% ==================================================

% Identificarea directa a stramosului
stramos(X, Y) :-
    parinte(X, Y).

% Identificarea recursiva a stramosului
stramos(X, Y) :-
    parinte(X, Z),
    stramos(Z, Y).

% Identificarea directa a descendentului
descendent(X, Y) :-
    parinte(Y, X).

% Identificarea recursiva a descendentului
descendent(X, Y) :-
    parinte(Y, Z),
    descendent(X, Z).


% ==================================================
% 12. VERIFICARI GENERALE
% ==================================================

% Persoana are copii
are_copii(X) :-
    parinte(X, _).

% Persoana are parinti
are_parinti(X) :-
    parinte(_, X).

% Persoana este parinte
este_parinte(X) :-
    parinte(X, _).

% Persoana este copil
este_copil(X) :-
    parinte(_, X).


% ==================================================
% 13. VALIDAREA DATELOR
% ==================================================

% Verifica daca o persoana este propriul parinte
parinte_invalid(X) :-
    parinte(X, X).

% Verifica daca o persoana are ambele genuri declarate
gen_invalid(X) :-
    barbat(X),
    femeie(X).

% Verifica daca exista o relatie de casatorie
% in care o persoana este casatorita cu ea insasi
casatorie_invalida(X) :-
    casatorit(X, X).

% Verifica daca baza de date nu contine aceste erori
date_valide :-
    \+ parinte_invalid(_),
    \+ gen_invalid(_),
    \+ casatorie_invalida(_).
