% Vorspann aus test/clpz_prims_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(clpz)).
% Ergebnis eines Ziels: yes(Ziel nach dem Aufruf), no, err(Fehler)
outcome(G, O) :-
    copy_term(G, G1),
    catch((call(G1) -> O = yes(G1) ; O = no), error(E, _), O = err(E)).
cmp(Ref, New) :-
    outcome(Ref, O1), outcome(New, O2),
    (   O1 = yes(R1), O2 = yes(R2) -> arg_eq(R1, R2, O1, O2)
    ;   O1 == O2 -> true
    ;   throw(verschieden(O1, O2))
    ).
% die Argumente vergleichen (die Ziele selbst heißen verschieden)
arg_eq(R1, R2, O1, O2) :-
    R1 = _:G1, R2 = _:G2, G1 =.. [_|A1], G2 =.. [_|A2],
    (   A1 == A2 -> true ; throw(verschieden(O1, O2)) ).
