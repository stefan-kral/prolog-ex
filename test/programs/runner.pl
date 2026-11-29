% Pruefer der Programm-Batterie, portabel (ISO, dazu findall/3 und
% length/2): laeuft in PrologEx, SWI-Prolog, Scryer und Trealla gleich.
% Ein Programm NAME.pl kommt mit NAME.checks.pl, darin Fakten
%   expect(Ziel, Schablone, Liste)   alle Loesungen, in Reihenfolge
%   expect_count(Ziel, N)            Anzahl der Loesungen
%   expect_first(Ziel, Schablone, T) erste Loesung (none: keine)
%   expect_error(Ziel, Formal)       wirft error(F, _), F eine Instanz
%                                    von Formal (subsumes_term/2)
%   expect_throw(Ziel, Ball)         wirft Ball (bis auf Variablennamen)
% Loesungen vergleicht der Pruefer bis auf Variablennamen (Variante:
% subsumes_term/2 in beide Richtungen), sonst gleich (==).
% failures(Fs): die verletzten Erwartungen mit dem, was herauskam;
% check_failure(E, F): ebenso fuer eine einzelne Erwartung E.
:- dynamic(expect/3).
:- dynamic(expect_count/2).
:- dynamic(expect_first/3).
:- dynamic(expect_error/2).
:- dynamic(expect_throw/2).

failures(Fs) :- findall(F, (checks_expectation(E), check_failure(E, F)), Fs).

checks_expectation(expect(G, T, L)) :- expect(G, T, L).
checks_expectation(expect_count(G, N)) :- expect_count(G, N).
checks_expectation(expect_first(G, T, X)) :- expect_first(G, T, X).
checks_expectation(expect_error(G, F)) :- expect_error(G, F).
checks_expectation(expect_throw(G, B)) :- expect_throw(G, B).

check_failure(expect(G, T, E), all(G)-got(L)) :-
    catch(findall(T, G, L), Err, L = error(Err)),
    \+ checks_variant(L, E).
check_failure(expect_count(G, N), count(G)-got(M)) :-
    catch((findall(x, G, L), length(L, M)), Err, M = error(Err)),
    M \== N.
check_failure(expect_first(G, T, E), first(G)-got(X)) :-
    catch((G -> X = T ; X = none), Err, X = error(Err)),
    \+ checks_variant(X, E).
check_failure(expect_error(G, F), error(G)-got(R)) :-
    checks_outcome(G, R),
    \+ ( R = thrown(error(E, _)), subsumes_term(F, E) ).
check_failure(expect_throw(G, B), throw(G)-got(R)) :-
    checks_outcome(G, R),
    \+ ( R = thrown(X), checks_variant(X, B) ).

checks_outcome(G, R) :- catch((G -> R = succeeded ; R = failed), Ball, R = thrown(Ball)).

checks_variant(A, B) :- subsumes_term(A, B), subsumes_term(B, A).

% fuer die Gegenproben in SWI und Scryer (cross.sh)
report :-
    failures(Fs),
    ( Fs == [] -> write(ok) ; write(Fs) ), nl.
