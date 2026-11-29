% Vorspann aus test/clpb_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(clpb)).
:- use_module(library(lists)).
:- use_module(library(dcgs)).
:- use_module(library(between)).
:- use_module(library(random)).
:- use_module(library(swi), [(=@=)/2]).

% Tauben (aus der Dokumentation)
pigeon(I, J, Rows, Cs) :-
        length(Rows, I), length(Row, J),
        maplist(same_length(Row), Rows),
        transpose(Rows, TRows),
        phrase((all_cards(Rows,[1]),all_cards(TRows,[0,1])), Cs).

all_cards([], _) --> [].
all_cards([Ls|Lss], Cs) --> [card(Cs,Ls)], all_cards(Lss, Cs).

transpose([], []).
transpose([F|Fs], Ts) :- transpose_(F, [F|Fs], Ts).
transpose_([], _, []).
transpose_([_|Rs], Ms, [Ts|Tss]) :-
        lists_firsts_rests(Ms, Ts, Ms1),
        transpose_(Rs, Ms1, Tss).
lists_firsts_rests([], [], []).
lists_firsts_rests([[F|Os]|Rest], [F|Fs], [Os|Oss]) :-
        lists_firsts_rests(Rest, Fs, Oss).

% XOR aus vier NAND-Gattern (aus der Dokumentation)
nand_gate(X, Y, Z) :- sat(Z =:= ~(X*Y)).
xor(X, Y, Z) :-
        nand_gate(X, Y, T1),
        nand_gate(X, T1, T2),
        nand_gate(Y, T1, T3),
        nand_gate(T2, T3, Z).

% Vergleich der Propagation: '$clpb_propagate'/2 (Elixir) gegen
% Triskas Prolog-Code, auf demselben BDD vor jeder Unifikation
ref_propagate(BDD, P) :-
        (   clpb:bdd_nodes(clpb:var_unbound, BDD, Nodes) ->
            clpb:bdd_variables_classification(BDD, Nodes, Classes),
            clpb:partition(clpb:var_class, Classes, Eqs, Bs, Ds),
            clpb:domain_consistency(Eqs, Vs=Values),
            clpb:aliasing_consistency(Bs, Ds, Goals),
            P = prop(Vs, Values, Goals)
        ;   P = skip
        ).

% zufällige Formel der Tiefe D über Vs
rf(0, Vs, V) :- !, random_member(V, Vs).
rf(D, Vs, F) :-
        random_integer(0, 9, K), D1 is D - 1,
        (   K =:= 0 -> rf(0, Vs, F)
        ;   K =:= 1 -> rf(D1, Vs, A), F = ~(A)
        ;   K =:= 2 -> rf(D1, Vs, A), rf(D1, Vs, B), F = A+B
        ;   K =:= 3 -> rf(D1, Vs, A), rf(D1, Vs, B), F = A*B
        ;   K =:= 4 -> rf(D1, Vs, A), rf(D1, Vs, B), F = #(A, B)
        ;   K =:= 5 -> rf(D1, Vs, A), rf(D1, Vs, B), F = (A=:=B)
        ;   K =:= 6 -> rf(D1, Vs, A), rf(D1, Vs, B), F = (A=<B)
        ;   K =:= 7 -> F = card([1], Vs)
        ;   rf(D1, Vs, A), rf(D1, Vs, B), F = (A*B =:= ~(B))
        ).

% ein Fall: gleiches Ergebnis? Art des Ergebnisses für die Statistik
compare_propagation(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs, 6),
        rf(4, Vs, F),
        clpb:parse_sat(F, Sat),
        clpb:sat_bdd(Sat, BDD),
        clpb:'$clpb_propagate'(BDD, P1),
        ref_propagate(BDD, P2),
        (   P1 == P2 -> true ; throw(verschieden(F, P1, P2)) ),
        (   BDD == 0 -> Kind = falsch
        ;   BDD == 1 -> Kind = wahr
        ;   P1 = prop(_, [], []) -> Kind = nichts
        ;   P1 = prop(_, _, []) -> Kind = fest
        ;   Kind = gleich
        ).

% mit Atomen (allquantifizierten Variablen): Elixir prüft wie
% bdd_variables_classification/3, ob der BDD nach Herausrechnen der
% anderen Variablen 1 ist; scheitern beide, ist das gleich
compare_propagation_atoms(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs0, 4), append(Vs0, [a,b], Vs),
        rf(3, Vs, F),
        catch(clpb:parse_sat(F, Sat), _, fail),
        clpb:sat_bdd(Sat, BDD),
        (   clpb:'$clpb_propagate'(BDD, P1) -> true ; P1 = scheitert ),
        (   ref_propagate(BDD, P2) -> true ; P2 = scheitert ),
        (   P1 == P2 -> true ; throw(verschieden(F, P1, P2)) ),
        (   P1 == scheitert -> Kind = scheitert ; Kind = prop ).

% existential/3 (Elixir) gegen existential_ref/3 (Triska)
compare_existential(Seed, Size) :-
        set_random(seed(Seed)),
        length(Vs, 6),
        rf2(5, Vs, F),
        clpb:parse_sat(F, Sat),
        clpb:sat_bdd(Sat, B),
        random_member(V, Vs),
        clpb:existential(V, B, N1),
        clpb:existential_ref(V, B, N2),
        canon(N1, C1), canon(N2, C2),
        (   C1 == C2, N1 == N2 -> true ; throw(verschieden(F, V, C1, C2)) ),
        clpb:bdd_nodes(N1, Ns), length(Ns, Size).

% parse_sat/2 (Elixir) gegen parse_sat_ref/2 (Triska): Ergebnis samt
% Indizes der Variablen, oder derselbe Fehler; je in findall/3, damit
% beide vom selben Zustand ausgehen
rp(0, Vs, F) :- !,
        random_integer(0, 14, K),
        (   K < 5 -> random_member(F, Vs)
        ;   K < 12 -> random_member(F, [a, b, 0, 1, v(_), v(1), [], v(0)])
        ;   random_member(F, [2, v(a), 1.0, f(x), -1, v(2), "s"])
        ).
rp(D, Vs, F) :-
        random_integer(0, 30, K), D1 is D - 1,
        (   K < 3 -> rp(0, Vs, F)
        ;   K < 5 -> rp(D1, Vs, A), F = ~(A)
        ;   K < 15 ->
            rp(D1, Vs, A), rp(D1, Vs, B),
            random_member(Op, [*, +, #, =:=, =\=, =<, >=, <, >]),
            F =.. [Op, A, B]
        ;   K < 18 ->
            rp(D1, Vs, A), rp(D1, Vs, B), random_member(Op, [+, *]),
            random_member(L, [[A,B], [A], [], [A|_], [A|x]]),
            F =.. [Op, L]
        ;   K < 20 -> random_member(X, Vs), rp(D1, Vs, A), F = (X^A)
        ;   K < 21 -> rp(D1, Vs, A), F = (a^A)
        ;   K < 24 ->
            rp(D1, Vs, A), rp(D1, Vs, B),
            random_member(Is, [[1], [0,2], [_], [1|_], x, [f(_)]]),
            random_member(Fs, [[A,B], [A], [A|_], y]),
            F = card(Is, Fs)
        ;   rp(D1, Vs, F)
        ).

parse_result(P, F, R) :-
        findall(R0,
                catch(( call(P, F, S),
                        term_variables(S, Vs),
                        maplist(clpb:var_index, Vs, Is),
                        R0 = ok(F, S, Is)
                      ), E, R0 = fehler(F, E)),
                [R]).

compare_parse(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs, 3),
        rp(4, Vs, F),
        parse_result(clpb:parse_sat, F, R1),
        parse_result(clpb:parse_sat_ref, F, R2),
        (   R1 =@= R2 -> true ; throw(verschieden(R1, R2)) ),
        functor(R1, Kind, _).

% sat_bdd/2 (Elixir) gegen sat_bdd_ref/2 (Triska): derselbe BDD samt
% Knoten-IDs und Zählerständen, oder derselbe Fehler
rs(0, Vs, F) :- !, random_member(F, [0, 1, a, b|Vs]).
rs(D, Vs, F) :-
        random_integer(0, 12, K), D1 is D - 1,
        (   K < 2 -> rs(0, Vs, F)
        ;   K < 3 -> rs(D1, Vs, A), F = ~(A)
        ;   K < 7 ->
            rs(D1, Vs, A), rs(D1, Vs, B),
            random_member(Op, [*, +, #, =:=, =<, <]),
            F =.. [Op, A, B]
        ;   K < 9 -> random_member(X, Vs), rs(D1, Vs, A), F = (X^A)
        ;   rs(D1, Vs, A), random_member(B, Vs), random_member(C, Vs),
            random_member(Is, [[1], [0,2], [1-2], [0-inf], [2,0-1], [3]]),
            random_member(Fs, [[A,B,C], [B,C], [B,B,C], [A], [C,B,A,B]]),
            F = card(Is, Fs)
        ).

bdd_result(P, F, R) :-
        findall(R0,
                catch(( clpb:parse_sat(F, Sat),
                        call(P, Sat, B),
                        canon(B, C),
                        b_getval_(N1, N2),
                        R0 = ok(F, B, C, N1, N2)
                      ), E, R0 = fehler(F, E)),
                [R]).

b_getval_(N1, N2) :-
        clpb:b_getval('$clpb_next_var', N1),
        clpb:b_getval('$clpb_next_node', N2).

compare_sat_bdd(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs, 4),
        rs(4, Vs, F),
        bdd_result(clpb:sat_bdd, F, R1),
        bdd_result(clpb:sat_bdd_ref, F, R2),
        (   R1 =@= R2 -> true ; throw(verschieden(R1, R2)) ),
        (   R1 = ok(_, B, _, _, _), integer(B) -> Kind = blatt
        ;   functor(R1, Kind, _)
        ).

% sat/1 (Elixir) gegen sat_ref/1 (Triska): mehrere Bedingungen
% nacheinander, dann Bindungen, Restziele und Zählerstände
sat_result(P, Vs, Fs, R) :-
        findall(R0,
                catch(( maplist(P, Fs) ->
                        copy_term(Vs, Ws, Gs),
                        b_getval_(N1, N2),
                        R0 = ok(Vs, Ws, Gs, N1, N2)
                      ; R0 = scheitert
                      ), E, R0 = fehler(E)),
                [R]).

compare_sat(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs, 5),
        random_integer(1, 4, K),
        length(Fs, K),
        maplist(rs(3, Vs), Fs),
        sat_result(clpb:sat, Vs, Fs, R1),
        sat_result(clpb:sat_ref, Vs, Fs, R2),
        (   R1 =@= R2 -> true ; throw(verschieden(Fs, R1, R2)) ),
        functor(R1, Kind, _).

% ganze Abläufe: sat/1, taut/2 und Bindungen (Hook beim Binden), einmal
% mit Elixir, einmal mit ref_mode (Triskas Code)
random_op(Vs, Op) :-
        random_integer(0, 11, K),
        random_member(X, Vs), random_member(Y, Vs),
        (   K < 4 -> rs(3, Vs, F), Op = sat(F)
        ;   K < 6 -> rs(2, Vs, F), Op = taut(F, _)
        ;   K < 7, random_integer(0, 2, 0) ->
            rs(3, Vs, F), Op = sat_count(F, _)
        ;   K < 7 -> random_member(B, [0, 1]), Op = (X = B)
        ;   K < 8 -> Op = (X = Y)
        ;   K < 9 ->
            random_member(A, [a, b]), Op = (X = A)
        ;   K < 10, random_integer(0, 2, 0) ->
            % zwei Bindungen in einer Unifikation
            random_member(Z, Vs), random_member(W, Vs),
            Op = (f(X, Y) = f(Z, W))
        ;   % über neue Variablen (sonst entstehen über Ketten wie
            % B = ~D, D = B^a zyklische Terme)
            rs(1, [_, _], F), Op = (X = F)
        ).

run_ops([]).
run_ops([Op|Ops]) :- call(Op), run_ops(Ops).

ops_result(Vs, Ops, R) :-
        findall(R0,
                catch(( run_ops(Ops) ->
                        copy_term(Vs-Ops, Ws, Gs),
                        b_getval_(N1, N2),
                        R0 = ok(Vs-Ops, Ws, Gs, N1, N2)
                      ; R0 = scheitert
                      ), E, R0 = fehler(E)),
                [R]).

compare_ops(Seed, Kind) :-
        set_random(seed(Seed)),
        length(Vs, 4),
        random_integer(1, 6, K),
        length(Ops, K),
        maplist(random_op(Vs), Ops),
        ops_result(Vs, Ops, R1),
        assertz(clpb:ref_mode),
        ops_result(Vs, Ops, R2),
        retractall(clpb:ref_mode),
        (   R1 =@= R2 -> true ; throw(verschieden(Ops, R1, R2)) ),
        functor(R1, Kind, _).

% ein Ziel einmal mit Elixir, einmal mit ref_mode
goal_result(G, R) :-
        term_variables(G, Vs),
        findall(R0,
                catch(( call(G) -> copy_term(Vs, Ws, Gs), R0 = ok(Vs, Ws, Gs)
                      ; R0 = scheitert
                      ), E, R0 = fehler(E)),
                [R]).

compare_goal(G, R1) :-
        goal_result(G, R1),
        assertz(clpb:ref_mode),
        goal_result(G, R2),
        retractall(clpb:ref_mode),
        (   R1 =@= R2 -> true ; throw(verschieden(G, R1, R2)) ).

% sat_count/2 nach einigen Bedingungen, mit Elixir und mit ref_mode
compare_count(Seed, N) :-
        set_random(seed(Seed)),
        length(Vs, 5),
        random_integer(0, 3, K),
        length(Fs, K),
        maplist(rs(3, Vs), Fs),
        random_integer(0, 3, J),
        (   J =:= 0 -> rs(3, Vs, C)
        ;   J =:= 1 -> C = +[1|Vs]
        ;   Vs = [A, B|_], C = +[1, A, B]
        ),
        G = (maplist(sat, Fs), sat_count(C, N)),
        goal_result(G, R1),
        assertz(clpb:ref_mode),
        goal_result(G, R2),
        retractall(clpb:ref_mode),
        (   R1 =@= R2 -> true ; throw(verschieden(G, R1, R2)) ),
        findall(N, catch(G, _, fail), Ns),
        (   Ns = [N0] -> N = N0 ; N = keine ).

% sat_ands//1 mit offenen Listen: dieselben Bindungen wie das Original
compare_sat_ands(G, P) :-
        copy_term(G, G1), copy_term(G, G2),
        G1 = [V1, F1], G2 = [V2, F2],
        sat_result(clpb:sat, V1, [F1], R1),
        sat_result(clpb:sat_ref, V2, [F2], R2),
        (   R1 =@= R2 -> P = R1 ; throw(verschieden(G, R1, R2)) ).

% Vergleich des BDD-Kerns: apply/4 (Elixir) gegen apply_ref/4 (Triska)
ref_bdd(V, N) :- var(V), !, clpb:make_node_ref(V, 0, 1, N).
ref_bdd(I, I) :- integer(I), !.
ref_bdd(S, N) :-
        S =.. [F,A,B], ref_bdd(A, NA), ref_bdd(B, NB),
        clpb:apply_ref(F, NA, NB, N).

% BDD als ite(Index, Low, High) – unabhängig von den Knoten-IDs
canon(I, I) :- integer(I), !.
canon(Node, ite(I, L, H)) :-
        clpb:node_var_low_high(Node, V, Low, High),
        clpb:var_index(V, I),
        canon(Low, L), canon(High, H).

% ohne card und ^ (apply/4 und make_node/4 allein)
rf2(0, Vs, V) :- !, random_member(V, Vs).
rf2(D, Vs, F) :-
        random_integer(0, 7, K), D1 is D - 1,
        (   K =:= 0 -> rf2(0, Vs, F)
        ;   K =:= 1 -> rf2(D1, Vs, A), F = ~(A)
        ;   K =:= 2 -> rf2(D1, Vs, A), rf2(D1, Vs, B), F = A+B
        ;   K =:= 3 -> rf2(D1, Vs, A), rf2(D1, Vs, B), F = A*B
        ;   K =:= 4 -> rf2(D1, Vs, A), rf2(D1, Vs, B), F = #(A, B)
        ;   K =:= 5 -> rf2(D1, Vs, A), rf2(D1, Vs, B), F = (A=:=B)
        ;   rf2(D1, Vs, A), rf2(D1, Vs, B), F = (A=<B)
        ).

compare_apply(Seed, Size) :-
        set_random(seed(Seed)),
        length(Vs, 6),
        rf2(5, Vs, F),
        clpb:parse_sat(F, Sat),
        clpb:sat_bdd(Sat, B1),
        ref_bdd(Sat, B2),
        canon(B1, C1), canon(B2, C2),
        (   C1 == C2, B1 == B2 -> true ; throw(verschieden(F, C1, C2)) ),
        clpb:bdd_nodes(B1, Ns), length(Ns, Size).

% Hilfsvariablen (Y, Z): project_attributes/2 blendet sie aus
hidden(X) :- sat(X =:= _Y*_Z).
hidden2(X, Y) :- sat(X =:= Y*Z), sat(Z =< Y).

% N Damen: je Zeile genau eine, je Spalte und Diagonale höchstens eine
queens(N, Qss) :-
        length(Qss, N),
        maplist(row(N), Qss),
        maplist(exactly_one, Qss),
        transpose(Qss, Cols),
        maplist(at_most_one, Cols),
        cells(Qss, 0, Cs),
        no_diagonal(Cs).
row(N, Qs) :- length(Qs, N).
exactly_one(Ls) :- sat(card([1], Ls)).
at_most_one(Ls) :- sat(card([0,1], Ls)).
cells([], _, []).
cells([R|Rs], I, Cs) :- row_cells(R, I, 0, Cs, Cs1), I1 is I+1, cells(Rs, I1, Cs1).
row_cells([], _, _, Cs, Cs).
row_cells([Q|Qs], I, J, [I-J-Q|Cs0], Cs) :- J1 is J+1, row_cells(Qs, I, J1, Cs0, Cs).
no_diagonal([]).
no_diagonal([C|Cs]) :- maplist(no_attack(C), Cs), no_diagonal(Cs).
no_attack(I1-J1-Q1, I2-J2-Q2) :-
        (   abs(I1-I2) =:= abs(J1-J2) -> sat(~(Q1*Q2)) ; true ).
