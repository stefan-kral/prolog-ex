% Vorspann aus test/backtrack_fast_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(freeze)).
p(1). p(a). p(2.0). p(f(x)). p(3).
q(1, a). q(2, b). q(3, c).
r(X) :- q(_, X).
r(z).
mx(X, Y, X) :- X >= Y, !.
mx(_, Y, Y).
k(X, Y, R) :- ( X < Y -> R = lt ; X =:= Y -> R = eq ; R = gt ).
e(L) :- findall(X-Y, ( member(X, [1, 2, 3]), ( X < 2 ; X > 2 ; Y = mid ) ), L).
