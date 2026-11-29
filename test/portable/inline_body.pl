% Vorspann aus test/inline_body_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(iso_ext)).
:- use_module(library(lists)).
:- use_module(library(swi)).
p(X) :- X = 1, Y is X + 1, Y > 1, integer(Y), a == a.
q(X, Y) :- X > 0, !, Y = pos.
q(_, neg).
r(X, Y) :- Y is 10 / X.
s(X) :- X = f(_), atom(X).
s(X) :- X = g.
w(X, Y) :- X = 1, Y = done.
t(X) :- !, X = 1.
t(2).
u(X, Y) :- X > 0, !, Y is X * 2.
u(_, 0).
det(G, D) :- setup_call_cleanup(true, G, D = ja), ( var(D) -> D = nein ; true ).
lp(0) :- !.
lp(N) :- a == a, N1 is N - 1, lp(N1).
% Ausgabe-Slots: zuerst Ergebnis von is oder Seite von = im Präfix
o1(X, Y) :- Z is X + 1, W = f(Z, V), V = Z, Y = W.
o2(Y) :- X = f(X), Y = X.
o3(Y) :- f(1) = X, Y = X.
o4(Y) :- X is foo + 1, Y = X.
o5(V, Y) :- X = V, Y = X.
o6(X, Y) :- X > 0, Z is X * 2, Z > 3, integer(Z), Y = Z.
% nichtdeterministisch: je Ebene ein Choice Point, ohne Bindungen
dn(N) :- N > 0, N1 is N - 1, dn(N1).
dn(_).
