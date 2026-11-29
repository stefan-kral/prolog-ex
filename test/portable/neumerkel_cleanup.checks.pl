% Erwartungen aus test/neumerkel_cleanup_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(setup_call_cleanup(true,X=1,X=2),[X],[[1]]).
expect(setup_call_cleanup(true,true,X=2),[X],[[2]]).
expect(setup_call_cleanup(S=1,G=2,C=3),[S,G,C],[[1,2,3]]).
expect(setup_call_cleanup((S=1;S=2),G=3,C=4),[S,G,C],[[1,3,4]]).
expect(catch(setup_call_cleanup(true,throw(goal),throw(cl)),Pat,true),[Pat],[[goal]]).
expect(catch((setup_call_cleanup(true,(G=1;G=2),throw(cl)),throw(cont)),Pat,true),[G,Pat],[[_,cont]]).
expect(catch(setup_call_cleanup(true,throw(a),setup_call_cleanup(true,fail,throw(b))),Pat,true),[Pat],[[a]]).
expect_count(setup_call_cleanup(fail,_,_),0).
expect_count(setup_call_cleanup(true,true,(true;throw(x))),1).
expect_count(setup_call_cleanup(true,true,fail),1).
expect_error(setup_call_cleanup(true,throw(unthrown),_),instantiation_error).
expect_error(setup_call_cleanup(true,X=true,X),instantiation_error).
expect_throw(setup_call_cleanup(throw(ex),_,_),ex).
expect_throw(setup_call_cleanup(X=throw(ex),true,X),ex).
