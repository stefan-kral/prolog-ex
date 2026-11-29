% Erwartungen aus test/clpz_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(X#=1+2,[X],[[3]]).
expect(3#=Y+2,[Y],[[1]]).
expect(zcompare(O,3,5),[O],[[<]]).
expect((tuples_in([[X,Y]],[[1,2],[2,3]]),X=2),[X,Y],[[2,3]]).
expect(X#=2^100,[X],[[1267650600228229401496703205376]]).
