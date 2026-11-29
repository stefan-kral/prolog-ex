% Hilfen für tools/portable/export.exs: aus einer Anfrage (als Atom) und
% der Art der Erwartung eine Tatsache für test/programs/runner.pl, als
% Text. Variablen, die einmal vorkommen, heißen _, die anderen wie in der
% Anfrage (oder V_1, V_2, ...).
px_gen(QA, Kind, A) :-
    read_term_from_atom(QA, G, [variable_names(Bs)]),
    px_vars(Bs, Vs),
    px_fact(Kind, G, Vs, F),
    px_names(F, Bs, Ns),
    with_output_to(atom(A), write_term(F, [quoted(true), variable_names(Ns)])).

px_vars([], []).
px_vars([N=V|Bs], Vs) :-
    ( sub_atom(N, 0, 1, _, '_') -> Vs = Vs1 ; Vs = [V|Vs1] ),
    px_vars(Bs, Vs1).

px_fact(count0, G, _, expect_count(G, 0)).
px_fact(count1, G, _, expect_count(G, 1)).
px_fact(all, G, Vs, expect(G, Vs, L)) :-
    findall(Vs-Gs, (G, copy_term(Vs, _, Gs)), L0),
    px_plain(L0, L).
px_fact(first, G, Vs, expect_first(G, Vs, X)) :-
    copy_term(G-Vs, G1-Vs1),
    ( G1 -> copy_term(Vs1, X0), px_plain([X0-[]], [X]) ; X = none ).
px_fact(error, G, _, F) :-
    copy_term(G, G1),
    catch((G1, fail ; true), B, true),
    nonvar(B),
    ( B = error(E, _) -> F = expect_error(G, E) ; F = expect_throw(G, B) ).

% Lösungen ohne Restbedingungen, azyklisch
px_plain([], []).
px_plain([V-Gs|T], [V|L]) :-
    ( Gs == [] ; Gs == true ), !,
    acyclic_term(V),
    px_plain(T, L).

px_names(F, Bs, Ns) :-
    term_variables(F, Vs),
    px_occ(F, [], Os),
    px_names(Vs, Bs, Os, 1, Ns).

px_names([], _, _, _, []).
px_names([V|Vs], Bs, Os, I, [N=V|Ns]) :-
    px_count(Os, V, 0, C),
    (   C =:= 1 -> N = '_', I1 = I
    ;   px_name(Bs, V, N0), \+ sub_atom(N0, 0, 1, _, '_') -> N = N0, I1 = I
    ;   number_codes(I, Ds), atom_codes(N, [0'V, 0'_|Ds]), I1 is I + 1
    ),
    px_names(Vs, Bs, Os, I1, Ns).

px_name([N=W|Bs], V, M) :- ( W == V -> M = N ; px_name(Bs, V, M) ).

px_occ(T, A, [T|A]) :- var(T), !.
px_occ(T, A, Os) :- T =.. [_|As], px_occ_l(As, A, Os).
px_occ_l([], A, A).
px_occ_l([T|Ts], A, Os) :- px_occ(T, A, A1), px_occ_l(Ts, A1, Os).

px_count([], _, C, C).
px_count([X|Xs], V, C0, C) :- ( X == V -> C1 is C0 + 1 ; C1 = C0 ), px_count(Xs, V, C1, C).
