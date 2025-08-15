% ---------- Basic Facts ----------
parent(john, mary).
parent(john, mark).
parent(susan, mary).
parent(susan, mark).

parent(mary, alice).
parent(mary, bob).
parent(tom, alice).
parent(tom, bob).

parent(mark, david).
parent(mark, emma).
parent(linda, david).
parent(linda, emma).

parent(alice, sophia).
parent(alice, jack).
parent(peter, sophia).
parent(peter, jack).

% Gender facts
male(john).
male(mark).
male(tom).
male(bob).
male(david).
male(jack).
male(peter).

female(susan).
female(mary).
female(linda).
female(alice).
female(emma).
female(sophia).

% ---------- Derived Relationships ----------
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

child_of(Child, Parent) :-
    parent(Parent, Child).

descendant(X, Y) :-
    parent(Y, X).
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).
