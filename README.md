# 🌳 Arbore genealogic – Prolog

## 🇷🇴 Română

### Descriere

**Arbore genealogic** este un proiect realizat în limbajul de programare Prolog, care modelează relațiile dintre membrii unei familii și permite identificarea legăturilor de rudenie dintre aceștia.

Proiectul utilizează fapte, predicate și reguli logice pentru a determina relații precum părinți, frați, surori, bunici, nepoți, unchi, mătuși, veri, strămoși și descendenți.

Scopul proiectului este de a demonstra utilizarea programării logice, a raționamentului declarativ și a recursivității.

## Funcționalități

- Identificarea mamei și a tatălui
- Identificarea fiilor și fiicelor
- Identificarea bunicilor și nepoților
- Identificarea fraților și surorilor
- Diferențierea fraților buni de frații vitregi
- Identificarea unchilor și mătușilor
- Identificarea verilor
- Identificarea străbunicilor
- Verificarea relațiilor de căsătorie
- Identificarea strămoșilor și descendenților prin recursivitate
- Verificarea existenței unor relații de familie
- Validarea unor date introduse în baza de cunoștințe
- Testarea automată a regulilor definite

## Tehnologii utilizate

- Prolog
- SWI-Prolog

## Structura proiectului

```text
arbore-genealogic-prolog/
│
├── familie.pl
├── teste.pl
└── README.md
```

## Instalare și utilizare

1. Instalează SWI-Prolog.
2. Clonează repository-ul.
3. Deschide consola SWI-Prolog.
4. Încarcă fișierul principal:

```prolog
?- consult('familie.pl').
```

5. Execută interogările dorite.

### Exemple de interogări

```prolog
?- tata(X, gina).
?- bunic(X, alex).
?- frate(X, paul).
?- unchi(X, alex).
?- stramos(X, alex).
?- descendent(X, mihai).
```

### Testare automată

Încarcă fișierul de teste:

```prolog
?- consult('teste.pl').
?- run_tests.
```

## Concepte de programare demonstrate

- Programare declarativă
- Reprezentarea cunoștințelor
- Fapte și predicate
- Reguli logice
- Variabile și unificare
- Recursivitate
- Backtracking
- Interogarea bazelor de cunoștințe
- Testare automată

---

## 🇬🇧 English 

### Description

**Family Tree** is a project developed in Prolog that models relationships between family members and identifies genealogical connections.

The project uses facts, predicates, and logical rules to determine relationships such as parents, siblings, grandparents, grandchildren, uncles, aunts, cousins, ancestors, and descendants.

The main purpose is to demonstrate declarative programming, logical reasoning, knowledge representation, and recursion.

## Features

- Mother and father identification
- Son and daughter identification
- Grandparents and grandchildren
- Brothers and sisters
- Full and half-sibling identification
- Uncles and aunts
- Cousins
- Great-grandparents
- Marriage relationships
- Ancestor and descendant identification using recursion
- Family relationship verification
- Basic knowledge base validation
- Automated testing of logical rules

## Technologies

- Prolog
- SWI-Prolog

## Project Structure

```text
arbore-genealogic-prolog/
│
├── familie.pl
├── teste.pl
└── README.md
```

## Installation and Usage

1. Install SWI-Prolog.
2. Clone this repository.
3. Open the SWI-Prolog console.
4. Load the main file:

```prolog
?- consult('familie.pl').
```

5. Run the desired queries.

### Example Queries

```prolog
?- tata(X, gina).
?- bunic(X, alex).
?- frate(X, paul).
?- unchi(X, alex).
?- stramos(X, alex).
?- descendent(X, mihai).
```

### Automated Testing

Load the test file and execute:

```prolog
?- consult('teste.pl').
?- run_tests.
```

## Programming Concepts Demonstrated

- Declarative programming
- Knowledge representation
- Facts and predicates
- Logical rules
- Variables and unification
- Recursion
- Backtracking
- Knowledge base querying
- Automated testing

---

## 👤 Autor / Author

**IonutD**
