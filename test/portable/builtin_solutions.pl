% Vorspann aus test/builtin_solutions_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
:- use_module(library(between)).
:- use_module(library(swi)).
f(1). f(2.0). f(a). f(g(1)). f(g(2)). f([x]). f(3).
k(a, 1). k(b, 2). k(a, 3). k(c, 4).
