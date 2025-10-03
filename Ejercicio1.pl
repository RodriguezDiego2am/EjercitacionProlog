% Hechos
padre(abraham, homero).
padre(abraham, herb).
padre(clancy, marge).
padre(clancy, patty).
padre(clancy, selma).
padre(homero, bart).
padre(homero, lisa).
padre(homero, maggie).

madre(mona, homero).
madre(mona, herb).
madre(jackie, marge).
madre(jackie, patty).
madre(jackie, selma).
madre(marge, bart).
madre(marge, lisa).
madre(marge, maggie).
madre(selma, ling).

% Reglas
abuelo(X,Y) :- padre(X,Z), padre(Z,Y).
abuelo(X,Y) :- padre(X,Z), madre(Z,Y).

abuela(X,Y) :- madre(X,Z), padre(Z,Y).
abuela(X,Y) :- madre(X,Z), madre(Z,Y).

hermano(X,Y) :- padre(P,X), padre(P,Y), X \== Y.
hermano(X,Y) :- madre(M,X), madre(M,Y), X \== Y.

hermana(X,Y) :- hermano(X,Y).

tio(X,Y) :- hermano(X,P), padre(P,Y).
tio(X,Y) :- hermano(X,P), madre(P,Y).

tia(X,Y) :- hermana(X,P), padre(P,Y).
tia(X,Y) :- hermana(X,P), madre(P,Y).