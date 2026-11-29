% Erwartungen aus test/neumerkel_length_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(length(L,0),[L],[[[]]]).
expect_count(length([_|_],0),0).
expect_count(length(2,0),0).
expect_count(length([_|2],0),0).
expect_count(length([_|2],_),0).
expect_count(length([_|2],2),0).
expect_count((N is 2^52,length([],N)),0).
expect_count((L=[a|L],length(L,0)),0).
expect_count((L=[a|L],length(L,7)),0).
expect_count((freeze(L,L=[]),length(L,L)),0).
expect_count((freeze(L,L=[_|L]),N is 2^64,length(L,N)),0).
expect_first(length(L,N),[L,N],[[],0]).
expect_error(atom_length(_,_),instantiation_error).
expect_error(atom_length(a,a),type_error(integer,a)).
expect_error(atom_length(a,1.5),type_error(integer,1.5)).
expect_error(atom_length(a,-1),domain_error(not_less_than_zero,-1)).
expect_error(atom_length(1,_),type_error(atom,1)).
expect_error(length(_,-1),domain_error(not_less_than_zero,-1)).
expect_error(length([],-1),domain_error(not_less_than_zero,-1)).
expect_error(length(a,-1),domain_error(not_less_than_zero,-1)).
expect_error(length([],-0.5),type_error(integer,-0.5)).
expect_error(length(_,-0.5),type_error(integer,-0.5)).
expect_error(length([a],1.0),type_error(integer,1.0)).
expect_error(length(_,1.0),type_error(integer,1.0)).
expect_error(length(_,1.5),type_error(integer,1.5)).
expect_error(length(_,1.0e99),type_error(integer,1.0e99)).
expect_error(length([],0+0),type_error(integer,0+0)).
expect_error(length([],-_),type_error(integer,-_)).
expect_error(length([a],-_),type_error(integer,-_)).
expect_error((L=[_|_],length(L,L)),type_error(integer,[_|_])).
expect_error((L=[_],length(L,L)),type_error(integer,[_])).
expect_error((L=[1],length(L,L)),type_error(integer,[1])).
