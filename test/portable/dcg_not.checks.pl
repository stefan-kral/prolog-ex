% Erwartungen aus test/dcg_not_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(phrase(look,[y],R),[R],[[[]]]).
expect(phrase(\+[a],[b],R),[R],[[[b]]]).
expect(phrase(\+[a],[],R),[R],[[[]]]).
expect(phrase((\+[b],[a]),[a,c],R),[R],[[[c]]]).
expect(phrase(\+ \+[X],[a],R),[X,R],[[_,[a]]]).
expect(phrase(twice([a]),[a,b],R),[R],[[[b]]]).
expect(phrase(n2,[a|R]),[R],[[[]]]).
expect((L=[],phrase(\+[a],L,R)),[L,R],[[[],[]]]).
expect(phrase(\+call(eq,a),[b],R),[R],[[[b]]]).
expect_count(phrase(look,[x],_),0).
expect_count(phrase(\+[a],[a],_),0).
expect_count(phrase(\+[_],[a],_),0).
expect_count(phrase(\+[],[a],_),0).
expect_count(phrase(twice([a]),[b],_),0).
expect_count(phrase(n1,[z]),1).
expect_count(phrase(n2,[z]),1).
expect_count(phrase(\+[a],_,_),0).
expect_count(phrase(\+pk,[],_),0).
expect_count(phrase(\+call(eq,a),[a],_),0).
expect_error(phrase(\+_,[a],_),instantiation_error).
expect_error(phrase(\+3,[a],_),type_error(callable,3)).
expect_error(phrase(bad,[a],_),type_error(callable,3)).
expect_error(call(\+,[a],[b],_),existence_error(procedure,(\+)/3)).
expect_error(phrase(call(\+,[a]),[b],_),existence_error(procedure,(\+)/3)).
