% Vorspann aus test/pcre_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(pcre)).
:- use_module(library(lists)).
zaehle(_, N0, N) :- N is N0 + 1.
sammle(S, L, [S|L]).
