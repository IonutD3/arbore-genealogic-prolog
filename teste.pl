
% ==================================================
% TESTE AUTOMATE - ARBORE GENEALOGIC
% ==================================================

:- begin_tests(arbore_genealogic).

% Testarea relatiei tata
test(tata) :-
    tata(dan, gina).

% Testarea relatiei mama
test(mama) :-
    mama(elena, gina).

% Testarea relatiei bunic
test(bunic) :-
    bunic(mihai, gina).

% Testarea relatiei bunica
test(bunica) :-
    bunica(ana, gina).

% Testarea relatiei frate
test(frate) :-
    frate(alex, paul).

% Testarea relatiei sora
test(sora) :-
    sora(irina, _),
    fail.

% Testarea relatiei stramos
test(stramos) :-
    stramos(mihai, gina).

% Testarea relatiei descendent
test(descendent) :-
    descendent(gina, mihai).

% Testarea relatiei casatorie
test(casatorie) :-
    sot(dan, elena).

% Testarea validitatii datelor
test(date_valide) :-
    date_valide.

% Testarea unei relatii inexistente
test(tata_inexistent, [fail]) :-
    tata(alex, mihai).

:- end_tests(arbore_genealogic).
