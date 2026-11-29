% Vorspann aus test/compiler_alias_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
:- use_module(library(dif)).
:- use_module(library(swi), [(*->)/2]).
p1(X, R) :- Y = X, R = f(Y).
p2(A, R) :- ( A > 0, Y = A ; true ), R = f(Y).
p3(R) :- _ = V, R = V.
p4(R) :- A = B, B = c, R = A.
p5 :- \+ (X = Y, Y \== X).
p6(L) :- findall(V, (V = W, member(W, [1,2])), L).
p7(R) :- ( X = Y, Y = 1 -> R = X ; R = no ).
p8(X, W) :- freeze(X, W = woke), Y = X, Y = 1.
p9(A, B, R) :- A = V, V = B, R = V.
p10(R) :- X = Y, ( Y = 1 ; Y = 2 ), R = X.
p11(R) :- ( X = Y ; X = z ), R = X-Y.
p12(X, R) :- Y = X, dif(Y, a), R = Y.
p13(R) :- X = Y, Y = Z, Z = W, W = 7, R = X.
p14(R) :- X = Y, R = Y, X = 3.
f1(X, Y) :- X = f(Y), !.
f1(_, none).
f2(X, Y) :- X = a, Y = b.
f3(X, W) :- X = 1, write(b), W = done.
f4(L) :- L = [_|_], length(L, 2).
f5(X, Y) :- f(Y) = X, Y > 0.
f6(X) :- X = f(X).
% fällt S0 = S1 weg, bleibt (C -> T) als erstes Argument von ; – das darf
% kein If-Then-Else werden (gefunden mit conformance/dcg_fuzz)
d1(A, S0) :- ( S0 = S1, ( S1 = _ -> fail ) ; A = x ).
d2(A, S0) :- ( S0 = S1, ( S1 = _ *-> fail ) ; A = x ).
d3(A, S0) :- ( S0 = S1, S1 = S2, ( S2 = _ -> fail ) ; A = x ).
d4(A) --> ( [], ( [] -> {fail} ) ; [A] ).
d4(f(B, B)) --> [a], [B].
