% Erwartungen aus test/neumerkel_corrigenda_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(compare(Order,3,5),[Order],[[<]]).
expect(compare(Order,d,d),[Order],[[=]]).
expect(compare(Order,Order,<),[Order],[[<]]).
expect(sort([1,1],Sorted),[Sorted],[[[1]]]).
expect(sort([1+Y,z,a,V,1,2,V,1,7.0,8.0,1+Y,1+2,8.0,-a,-X,a],Sorted),[Y,V,X,Sorted],[[V_1,V_2,V_3,[V_2,7.0,8.0,1,2,a,z,-V_3,-a,1+V_1,1+2]]]).
expect(sort([X,1],[1,1]),[X],[[1]]).
expect(sort([f(U),U,U,f(V),f(U),V],L),[U,V,L],[[V_1,V_2,[V_1,V_2,f(V_1),f(V_2)]]]).
expect(keysort([1-1,1-1],Sorted),[Sorted],[[[1-1,1-1]]]).
expect(keysort([2-99,1-a,3-f(_),1-z,1-a,2-44],Sorted),[Sorted],[[[1-a,1-z,1-a,2-99,2-44,3-f(_)]]]).
expect(keysort([X-1,1-1],[2-1,1-1]),[X],[[2]]).
expect(term_variables(t,Vars),[Vars],[[[]]]).
expect(term_variables(A+B*C/B-D,Vars),[A,B,C,D,Vars],[[V_1,V_2,V_3,V_4,[V_1,V_2,V_3,V_4]]]).
expect((S=B+T,T=A*B,term_variables(S,Vars)),[S,B,T,A,Vars],[[V_1+V_2*V_1,V_1,V_2*V_1,V_2,[V_1,V_2]]]).
expect((T=A*B,S=B+T,term_variables(S,Vars)),[T,A,B,S,Vars],[[V_1*V_2,V_1,V_2,V_2+V_1*V_2,[V_2,V_1]]]).
expect(term_variables(A+B+B,[B|Vars]),[A,B,Vars],[[V_1,V_1,[V_1]]]).
expect(call(functor(F,c),0),[F],[[c]]).
expect(call(call(call(atom_concat,pro),log),Atom),[Atom],[[prolog]]).
expect(call(;,X=1,Y=2),[X,Y],[[1,_],[_,2]]).
expect(catch(_,error(E,_),true),[E],[[instantiation_error]]).
expect(X is +1,[X],[[1]]).
expect(X is 7 div 2,[X],[[3]]).
expect(X is -7 div 2,[X],[[-4]]).
expect(current_op(P,fy,+),[P],[[200]]).
expect(current_op(P,yfx,div),[P],[[400]]).
expect(X is max(2,3),[X],[[3]]).
expect(X is max(2.0,3),[X],[[3]]).
expect(X is max(2,3.0),[X],[[3.0]]).
expect(X is min(2,3),[X],[[2]]).
expect(X is min(2,3.0),[X],[[2]]).
expect(X is min(2.0,3),[X],[[2.0]]).
expect(X is 0^0,[X],[[1]]).
expect(X is 3^1.0,[X],[[3.0]]).
expect(X is 3^3,[X],[[27]]).
expect(X is 3^27,[X],[[7625597484987]]).
expect(X is 3^3^3,[X],[[7625597484987]]).
expect(X is 1^ -1,[X],[[1]]).
expect(X is -1^ -1,[X],[[-1]]).
expect(X is -1^ -2,[X],[[1]]).
expect(X is -1^ -2,[X],[[1]]).
expect(X is 2^ -1.5,[X],[[0.3535533905932738]]).
expect(X is 2.0^ -1,[X],[[0.5]]).
expect(X is -1.0**(1+0),[X],[[-1.0]]).
expect(X is asin(0.5),[X],[[0.5235987755982989]]).
expect(X is 2*asin(1),[X],[[3.141592653589793]]).
expect(X is acos(-1),[X],[[3.141592653589793]]).
expect(X is atan2(1,0),[X],[[1.5707963267948966]]).
expect(X is atan2(0,-1),[X],[[3.141592653589793]]).
expect(X is tan(0.5),[X],[[0.5463024898437905]]).
expect(X is pi,[X],[[3.141592653589793]]).
expect(X is 10 xor 12,[X],[[6]]).
expect(X is 125 xor 255,[X],[[130]]).
expect(X is -10 xor 12,[X],[[-6]]).
expect(X is 7/ -3,[X],[[-2.3333333333333335]]).
expect(bagof(X,(X=2;X=1),S),[X,S],[[_,[2,1]]]).
expect(findall(X,fail,S),[X,S],[[_,[]]]).
expect((X= -1,integer(X)),[X],[[-1]]).
expect((X= - (1),\+integer(X)),[X],[[- (1)]]).
expect((X= - -1,X= -Y,integer(Y)),[X,Y],[[- -1,-1]]).
expect((X= -1^2,X=A^B,A== -1),[X,A,B],[[-1^2,-1,2]]).
expect(X is 244124086793065425827-2.4412408679306543e20,[X],[[0.0]]).
expect(X is e,[X],[[2.718281828459045]]).
expect(X is lsb(8),[X],[[3]]).
expect(X is popcount(7),[X],[[3]]).
expect(X is gcd(12,18),[X],[[6]]).
expect(X is copysign(2,-0.0),[X],[[-2.0]]).
expect(X is log(2,8),[X],[[3.0]]).
expect(X is sinh(0),[X],[[0.0]]).
expect(X is sign(-2.5),[X],[[-1.0]]).
expect(X is truncate(2.5),[X],[[2]]).
expect(X is log2(8),[X],[[3.0]]).
expect_count(subsumes_term(a,a),1).
expect_count(subsumes_term(f(_,_),f(Z,Z)),1).
expect_count(subsumes_term(f(Z,Z),f(_,_)),0).
expect_count(subsumes_term(g(X),g(f(X))),0).
expect_count(subsumes_term(X,f(X)),0).
expect_count((subsumes_term(X,Y),subsumes_term(Y,f(X))),1).
expect_count(callable(a),1).
expect_count(callable(3),0).
expect_count(callable(_),0).
expect_count(callable((1,2)),1).
expect_count(ground(3),1).
expect_count(ground(a(1,_)),0).
expect_count(acyclic_term(a(1,_)),1).
expect_count(compare(<,<,<),0).
expect_count(sort([1,1],[1,1]),0).
expect_count(\+ \+ (L=[a|L],catch(sort(L,_),error(type_error(list,E),_),true),E==L),1).
expect_count(\+ \+ (L=[a|L],catch(msort(L,_),error(type_error(list,E),_),true),E==L),1).
expect_count(\+ \+ (Pairs=[1-2|Pairs],catch(keysort(Pairs,_),error(type_error(list,E),_),true),E==Pairs),1).
expect_count(call(integer,3),1).
expect_count(call(;,(true->fail),_=1),0).
expect_count((functor(F,f,255),catch(call(F,a),error(representation_error(R),_),true),R==max_arity),1).
expect_count(integer(-1),1).
expect_count(current_predicate(elk/_),0).
expect_count(atom_number('1.0e400',_),0).
expect_count(?=(a,a),1).
expect_count(?=(a,b),1).
expect_count(?=(_,_),0).
expect_count(?=(X,X),1).
expect_count(?=(f(_),f(a)),0).
expect_count(?=(f(_,b),f(a,c)),1).
expect_error(compare(1+2,3,3.0),type_error(atom,1+2)).
expect_error(compare(>=,3,3.0),domain_error(order,>=)).
expect_error(sort(_,_),instantiation_error).
expect_error(sort([a|_],_),instantiation_error).
expect_error(sort(a,_),type_error(list,a)).
expect_error(sort([a|b],_),type_error(list,[a|b])).
expect_error(sort([],a),type_error(list,a)).
expect_error(sort([],[a|b]),type_error(list,[a|b])).
expect_error(keysort(_,_),instantiation_error).
expect_error(keysort(a,_),type_error(list,a)).
expect_error(keysort([],a),type_error(list,a)).
expect_error(keysort([_],_),instantiation_error).
expect_error(keysort([a],_),type_error(pair,a)).
expect_error(keysort([],[a]),type_error(pair,a)).
expect_error(term_variables(t,[_,_|a]),type_error(list,[_,_|a])).
expect_error(call(_,a),instantiation_error).
expect_error(call(1,a),type_error(callable,1)).
expect_error(call(',',fail,1),type_error(callable,(fail,1))).
expect_error((Y=(write(3),3),call(Y)),type_error(callable,(write(3),3))).
expect_error(_ is 7 div 0,evaluation_error(zero_divisor)).
expect_error(_ is 2^ -1,type_error(float,2)).
expect_error(_ is 0^ -1,evaluation_error(undefined)).
expect_error(_ is 0** -1,evaluation_error(undefined)).
expect_error(_ is 0.0** -1,evaluation_error(undefined)).
expect_error(_ is asin(2),evaluation_error(undefined)).
expect_error(_ is acos(1.5),evaluation_error(undefined)).
expect_error(_ is atan2(0,0),evaluation_error(undefined)).
expect_error(_ is foo+1,type_error(evaluable,foo/0)).
expect_error(write_term(1,[quoted(non_boolean)]),domain_error(write_option,quoted(non_boolean))).
expect_error(write_term(1,[quoted(_)]),instantiation_error).
expect_error(write_term(1,[foo]),domain_error(write_option,foo)).
expect_error(write_term(1,foo),type_error(list,foo)).
expect_error(write_term(1,[_]),instantiation_error).
expect_error(read_term_from_atom('foo.',_,[foo]),domain_error(read_option,foo)).
expect_error((current_prolog_flag(max_arity,A),X is A+1,functor(_,foo,X)),representation_error(max_arity)).
expect_error(bagof(_,_,_),instantiation_error).
expect_error(bagof(_,_^_,_),instantiation_error).
expect_error((:-_),existence_error(procedure,(:-)/1)).
expect_error(call((_:-_)),existence_error(procedure,(:-)/2)).
expect_error(current_predicate(foo),type_error(predicate_indicator,foo)).
expect_error(current_predicate(elk/a),type_error(predicate_indicator,elk/a)).
expect_error(current_predicate(1/_),type_error(predicate_indicator,1/_)).
expect_error(number_chars(_,['1','.','0',e,'4','0','0']),representation_error(max_float)).
expect_error(number_codes(_,[49,46,48,101,52,48,48]),representation_error(max_float)).
expect_error(read_term_from_atom('1.0e400',_,[]),representation_error(max_float)).
expect_error(read_term_from_atom('-1.0e400',_,[]),representation_error(max_float)).
expect_error((length(L,256),maplist(=(a),L),atomic_list_concat(L,',',A0),atomic_list_concat(['f(',A0,').'],A),read_term_from_atom(A,_,[])),representation_error(max_arity)).
expect_error(_ is trig,type_error(evaluable,trig/0)).
