% Vorspann aus test/types_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(types)).
:- use_module(library(mutables)).
e(G, E) :- catch((G, E = ok), error(E0, E1), E = E0/E1).
