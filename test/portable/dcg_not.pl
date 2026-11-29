% Vorspann aus test/dcg_not_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(dcgs)).
:- use_module(library(lists)).
look --> \+ [x], [y].
n1 --> \+ ( !, [b] ), [a].
n1 --> [z].
n2 --> \+ ( [a], !, {fail} ), [a].
n2 --> [z].
pk, [x] --> [].
eq(X, [X|T], T).
% lädt (SWI lehnt es schon beim Laden ab): der Fehler kommt erst, wenn
% \+ ausgeführt wird, wie \+ phrase(3, S0, _)
bad --> \+ 3.
twice(G) --> \+ \+ G, G.
