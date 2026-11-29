% Erwartungen aus test/inline_body_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(p(X),[X],[[1]]).
expect(q(5,Y),[Y],[[pos]]).
expect(q(-5,Y),[Y],[[neg]]).
expect(findall(X,s(X),L),[X,L],[[_,[g]]]).
expect(catch(r(0,_),error(E,_),true),[E],[[evaluation_error(zero_divisor)]]).
expect(catch(r(a,_),error(E,_),true),[E],[[type_error(evaluable,a/0)]]).
expect(call_with_inference_limit(p(_),5,R),[R],[[!]]).
expect(call_with_inference_limit(p(_),4,R),[R],[[inference_limit_exceeded]]).
expect(findall(Y,u(3,Y),L),[Y,L],[[_,[6]]]).
expect(findall(Y,u(-3,Y),L),[Y,L],[[_,[0]]]).
expect(det(u(3,Y),D),[Y,D],[[6,ja]]).
expect(findall(X,t(X),L),[X,L],[[_,[1]]]).
expect(call_with_inference_limit(lp(5000),100000,R),[R],[[!]]).
expect(o1(1,Y),[Y],[[f(2,2)]]).
expect(o3(Y),[Y],[[f(1)]]).
expect(catch(o4(_),error(E,_),true),[E],[[type_error(evaluable,foo/0)]]).
expect(o6(2,Y),[Y],[[4]]).
expect(call_with_inference_limit(o6(2,Y),5,R),[Y,R],[[_,inference_limit_exceeded]]).
expect(call_with_inference_limit(o6(2,Y),6,R),[Y,R],[[4,!]]).
expect(findall(N,(between(1,6,L),call_with_inference_limit(o1(1,_),L,N)),Ns),[N,L,Ns],[[_,_,[inference_limit_exceeded,inference_limit_exceeded,inference_limit_exceeded,inference_limit_exceeded,!,!]]]).
expect_count((freeze(X,fail),\+w(X,_)),1).
expect_count(t(1),1).
expect_count(t(2),0).
expect_count(catch(call_with_time_limit(5,lp(20000)),_,true),1).
expect_count((o2(Y),Y=f(Z),Z==Y),1).
expect_count(o6(1,_),0).
