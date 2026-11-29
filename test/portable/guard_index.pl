% Vorspann aus test/guard_index_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(iso_ext)).
:- use_module(library(lists)).
art(X, zahl) :- integer(X).
art(X, gleit) :- float(X).
art(X, atom) :- atom(X).
art(X, liste) :- X = [_|_].
art(X, struktur) :- compound(X).
art(X, var) :- var(X).
art(3, drei).
n(X, n) :- number(X).
n(X, a) :- atomic(X).
n(X, c) :- callable(X).
det(G, D) :- setup_call_cleanup(true, G, D = ja), ( var(D) -> D = nein ; true ).
f([], leer) :- !.
f([_|_], voll) :- !.
f(_, sonst).
g(1, eins) :- !.
g(X, zahl) :- integer(X).
h(X, z) :- integer(X), !.
h(X, a) :- atom(X), !.
p(x, g(1)).
q(1, a) :- !.
q(2, b).
w(X, Y) :- integer(X), !, Y = z.
w(X, a) :- atom(X).
:- dynamic(d/1).
d(X) :- integer(X), !.
d(a).
