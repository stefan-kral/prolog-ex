% Vorspann aus test/fact_index_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(freeze)).
:- use_module(library(iso_ext)).
e(1, a, f(x)).
e(2, b, f(y)).
e(3, a, g(x)).
e(4, c, f(x)).
e(5, b, [1,2]).
e(6, a, []).
e(7, d, f(x, y)).
e(8, a, 1.0).
e(9, b, 1).
e(10, c, '[]').
% mit Variablen an der zweiten Stelle (kommen in jede Liste)
v(1, a).
v(2, X) :- X = any.
v(3, b).
v(4, a).
v(5, _).
v(6, c).
v(7, a).
v(8, b).
v(9, d).
% Regeln mit Köpfen wie Fakten
r(1, x, one).
r(2, y, two) :- true.
r(3, x, three) :- 1 < 2.
r(4, z, four).
r(5, x, five).
r(6, y, six).
r(7, x, seven).
r(8, w, eight).
:- dynamic(d/2).
d(1, a). d(2, b). d(3, a). d(4, c). d(5, a). d(6, b). d(7, a). d(8, c).
% zu wenige Klauseln für den Index (gleiches Ergebnis)
s(1, a). s(2, b). s(3, a).
inf(G, I) :- statistics(inferences, I0), call(G), statistics(inferences, I1), I is I1 - I0.
