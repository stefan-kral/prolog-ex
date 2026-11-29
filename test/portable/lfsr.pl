% Vorspann aus test/lfsr_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lfsr)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(iso_ext)).
alle(S, []) :- lfsr_done(S), !.
alle(S0, [X|Xs]) :- lfsr_next(S0, X, S), alle(S, Xs).
% jede Zahl in 1..2^N−1 genau einmal, die letzte ist der Seed
voll(Seed, N, K) :-
    ( K == d -> lfsr_make(Seed, N, S) ; lfsr_make(Seed, N, K, S) ),
    alle(S, Xs), length(Xs, L), sort(Xs, Ys), length(Ys, L2), last(Xs, La),
    M is 2^N-1, L =:= M, L2 =:= M, La =:= Seed.
