% Vorspann aus test/list_sicstus_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
plus3(X, Y, Z) :- Z is X + Y.
same_key(K-_, K-_).
dbl(X, Y) :- X > 1, Y is X * 2.
