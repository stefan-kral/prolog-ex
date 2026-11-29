% Vorspann aus test/clpz_queue_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(clpz)).
:- use_module(library(lists)).
:- use_module(library(swi), [(=@=)/2, term_attvars/2]).
% Zustand: die attributierten Variablen von T mit allen Attributen
dump(T, Vs-As) :- term_attvars(T, Vs), maplist(attrs, Vs, As).
attrs(V, A) :- clpz:get_atts(V, A).
% alle Lösungen (höchstens 3) mit Zustand, oder err(E)
run(G, T, R) :-
    catch(findall(T-D, (call(G), dump(T, D)), R0), error(E, _), R0 = err(E)),
    (   R0 = [_,_,_|_] -> R0 = [A,B,C|_], R = [A,B,C] ; R = R0 ).
same(G1, G2, T) :-
    run(G1, T, R1), run(G2, T, R2),
    (   R1 =@= R2 -> true ; throw(verschieden(R1, R2)) ).
% verify_attributes/3 in Elixir; sein Weckziel '$clpz_do_queue'(Q) ist
% phrase(do_queue, [Q], _) des Originals (ohne den Umweg über phrase/3)
va(X, O, G) :- clpz:verify_attributes(X, O, G0), maplist(dq, G0, G).
dq(G0, G) :- ( G0 = clpz:'$clpz_do_queue'(Q) -> G = phrase(do_queue, [Q], _) ; G = G0 ).
% Einträge e(N) in die Warteschlangen einiger Variablen (Teil K)
fill([], _).
fill([V-K|Rest], N) :-
    (   var(V), clpz:variable_queue(V, Q) ->
        phrase(clpz:insert_queue_ref(e(N), K), [Q], _)
    ;   true
    ),
    N1 is N + 1, fill(Rest, N1).
% die gcc-Propagatoren an X (pgcc_check, pgcc_check_single)
gcc_props(X, Ps) :-
    clpz:get_atts(X, clpz(clpz_attr(_,_,_,_,fd_props(A,B,C),_))),
    append([A,B,C], L), include(is_gcc, L, Ps).
% pgcc(Xs, Pairs, Pairs1) an X
pgcc_of(X, Xs, Pairs1) :-
    clpz:get_atts(X, clpz(clpz_attr(_,_,_,_,fd_props(A,B,C),_))),
    append([A,B,C], L), member(propagator(pgcc(Xs, _, Pairs1), _), L), !.
is_gcc(propagator(F, _)) :- functor(F, N, _), memberchk(N, [pgcc_check, pgcc_check_single]).
% X = V bei abgeschalteter Queue von X (der Hook reiht nur ein)
quiet_bind(X-V) :-
    (   var(X), clpz:variable_queue(X, Q), clpz:fd_get(X, D, _),
        clpz:domain_contains(D, V) ->
        phrase(clpz:disable_queue, [Q], _), X = V, phrase(clpz:enable_queue, [Q], _)
    ;   true
    ).
% X ≠ V ohne Propagation (die Einträge in eine neue Queue)
quiet_neq(X-V) :-
    (   var(X), clpz:fd_get(X, D, Ps) ->
        clpz:domain_remove(D, V, D1),
        clpz:new_queue(Q), phrase(clpz:fd_put(X, D1, Ps), [Q], _)
    ;   true
    ).
% G mit ein- oder ausgeschalteten Abkürzern
fast(F, G) :- clpz:'$clpz_fast'(F), call(G).
% eine Variable mit Domäne und eine neue, kleinere Domäne für sie
pick(Vs, X, D, Ps) :-
    member(X, Vs), clpz:fd_get(X, D0, Ps), clpz:default_domain(All), D0 \== All, !,
    clpz:domain_infimum(D0, I), clpz:domain_supremum(D0, S),
    (   integer(I) -> clpz:domain_remove(D0, I, D)
    ;   integer(S) -> clpz:domain_remove(D0, S, D)
    ;   clpz:interval(-1, 1, M), clpz:domains_intersection(D0, M, D)
    ).
