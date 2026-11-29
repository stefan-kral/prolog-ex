% Vorspann aus test/number_theory_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(arithmetic)).
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(time)).
:- use_module(library(iso_ext)).
fzx(X, F) :- N is X, factorize(N, F).
e(G, E) :- catch((G, E = ok), error(E0, C), E = E0/C).
% Probedivision als Referenz
slow_prime(N) :- N >= 2, S is truncate(sqrt(N)), \+ (between(2, S, D), N mod D =:= 0).
% Zerlegung prüfen: Produkt, Primzahlen, aufsteigend, Exponenten >= 1
fz_ok(N) :-
    factorize(N, PEs), prod(PEs, 1, N), all_prime(PEs),
    pairs_keys(PEs, Ps), sort(Ps, Ps), length(Ps, L), length(PEs, L).
prod([], A, A).
prod([P-E|T], A0, A) :- E >= 1, A1 is A0 * P^E, prod(T, A1, A).
all_prime([]).
all_prime([P-_|T]) :- slow_or_bpsw(P), all_prime(T).
fac_ref(0, 1) :- !.
fac_ref(N, F) :- M is N - 1, fac_ref(M, F0), F is F0 * N.
slow_or_bpsw(P) :- ( P < 10^8 -> slow_prime(P) ; is_prime(P) ).
pairs_keys([], []).
pairs_keys([K-_|T], [K|Ks]) :- pairs_keys(T, Ks).
% die frühere expmod/4 in Prolog (Scryer)
ref_expmod(_, _, 1, _, 0) :- !.
ref_expmod(_, 0, _, R, R) :- !.
ref_expmod(B0, E0, M, C0, R) :-
    E0 /\ 1 =:= 1, C is (C0 * B0) mod M, !,
    E is E0 >> 1, B is (B0 * B0) mod M, ref_expmod(B, E, M, C, R).
ref_expmod(B0, E0, M, C, R) :-
    E is E0 >> 1, B is (B0 * B0) mod M, ref_expmod(B, E, M, C, R).
