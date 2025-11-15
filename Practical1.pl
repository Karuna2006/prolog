% --- Family Tree Representation and Relationships in Prolog ---

% =================================================================
% 1. BASE FACTS: GENDER
% =================================================================

male(arthur).
male(george).
male(peter).
male(william).
male(david).

female(martha).
female(elaine).
female(laura).
female(susan).
female(jane).
female(lily).

% =================================================================
% 2. BASE FACTS: PARENT-CHILD RELATIONSHIP
% parent(Parent, Child).
% =================================================================

% Generation 1 (G1) parents of G2
parent(arthur, peter).
parent(martha, peter).
parent(arthur, laura).
parent(martha, laura).

parent(george, susan).
parent(elaine, susan).

% Generation 2 (G2) parents of G3
parent(peter, david).
parent(laura, david).
parent(peter, jane).
parent(laura, jane).

parent(william, lily).
parent(susan, lily).

% =================================================================
% 3. RULES: DIRECT RELATIONSHIPS
% =================================================================

% Rule: Father is a parent who is male.
father(F, C) :- parent(F, C), male(F).

% Rule: Mother is a parent who is female.
mother(M, C) :- parent(M, C), female(M).

% Rule: Child is the inverse of parent.
child(C, P) :- parent(P, C).

% =================================================================
% 4. RULES: GENERATIONAL RELATIONSHIPS
% =================================================================

% Rule: Grandparent is a parent of a parent.
grandparent(GP, GC) :-
    parent(GP, P), % GP is a parent of P
    parent(P, GC). % P is a parent of GC

% Rule: Grandmother is a grandparent who is female.
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).

% Rule: Grandson is a grandchild who is male.
grandson(GS, GP) :- grandchild(GS, GP), male(GS).

% Rule: Ancestor is a direct parent...
ancestor(A, D) :- parent(A, D).
% ... or a parent of an ancestor (recursive definition).
ancestor(A, D) :-
    parent(A, P),
    ancestor(P, D).

% =================================================================
% 5. RULES: HORIZONTAL RELATIONSHIPS (Siblings, Cousins)
% =================================================================

% Rule: Sibling means X and Y share a parent (Z) and are not the same person.
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y. % Ensure they are not the same person

% Rule: Brother is a sibling who is male.
brother(B, S) :- sibling(B, S), male(B).

% Rule: Sister is a sibling who is female.
sister(S, B) :- sibling(S, B), female(S).

% Rule: Aunt/Uncle is a sibling of the parent.
aunt(A, N) :-
    parent(P, N),  % P is the parent of N
    sibling(A, P), % A is a sibling of P
    female(A).     % A is female

uncle(U, N) :-
    parent(P, N),  % P is the parent of N
    sibling(U, P), % U is a sibling of P
    male(U).       % U is male

% Rule: Cousins share a grandparent (GP) but are not siblings.
cousin(X, Y) :-
    grandparent(GP, X),
    grandparent(GP, Y),
    \+ sibling(X, Y), % X and Y are not siblings
    X \= Y. % Ensure they are not the same person

% Rule: Half-sibling (Shares only one parent)
half_sibling(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    P1 = P2, % Share one common parent
    parent(P3, X),
    parent(P4, Y),
    P3 \= P4, % Do not share the other parent
    X \= Y.
