% Erwartungen aus test/builtin_solutions_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(findall(X,between(1,5,X),L),[X,L],[[_,[1,2,3,4,5]]]).
expect(findall(X,(between(1,5,X),X>3),L),[X,L],[[_,[4,5]]]).
expect(findall(X-Y,nth1(X,[a,b,c],Y),L),[X,Y,L],[[_,_,[1-a,2-b,3-c]]]).
expect(findall(X,member(f(X),[f(1),g(2),f(3)]),L),[X,L],[[_,[1,3]]]).
expect((X=3,findall(X,between(1,5,X),L)),[X,L],[[3,[3]]]).
expect(findall(Y,(Y=b,member(Y,[a,b,c])),L),[Y,L],[[_,[b]]]).
expect(findall(Y,(Y=f(1),member(Y,[f(2),f(1)])),L),[Y,L],[[_,[f(1)]]]).
expect(findall(X,(between(1,inf,X),(X>=3,!;true)),L),[X,L],[[_,[1,2,3]]]).
expect(call_cleanup(between(3,3,X),D=det),[X,D],[[3,det]]).
expect(findall(D,call_cleanup(between(1,2,_),D=det),L),[D,L],[[_,[_,det]]]).
expect(findall(x,repeat(4),L),[L],[[[x,x,x,x]]]).
expect(findall(D,call_cleanup(repeat(2),D=det),L),[D,L],[[_,[_,det]]]).
expect(catch(repeat(a),error(E,_),true),[E],[[type_error(integer,a)]]).
expect(findall(N,(between(1,3,X),N is X*10),L),[N,X,L],[[_,_,[10,20,30]]]).
expect(findall(X,f(X),L),[X,L],[[_,[1,2.0,a,g(1),g(2),[x],3]]]).
expect(findall(Y,f(g(Y)),L),[Y,L],[[_,[1,2]]]).
expect(findall(X-Y,k(X,Y),L),[X,Y,L],[[_,_,[a-1,b-2,a-3,c-4]]]).
expect(findall(Y,k(a,Y),L),[Y,L],[[_,[1,3]]]).
expect(call_cleanup(k(c,Y),D=det),[Y,D],[[4,det]]).
expect(findall(D,call_cleanup(f(_),D=det),L),[D,L],[[_,[_,_,_,_,_,_,det]]]).
expect(findall(X,(f(X),integer(X)),L),[X,L],[[_,[1,3]]]).
expect(findall([X|Y],(member(X,[a]),Y=b),L),[X,Y,L],[[_,_,[[a|b]]]]).
expect(findall(f(X,g(Y)),(X=1,Y=2),L),[X,Y,L],[[_,_,[f(1,g(2))]]]).
expect(findall(X-Y,(between(1,3,X),(X=:=2->Y=zwei;Y=sonst)),L),[X,Y,L],[[_,_,[1-sonst,2-zwei,3-sonst]]]).
expect_count((findall(Y,member(Y,[f(_),g(a)]),L),L=[f(Z)|_],var(Z)),1).
expect_count(((member(0.0,[-0.0])->R=ja;R=nein),(0.0= -0.0->S=ja;S=nein),R==S),1).
expect_count(\+member(1,[1.0]),1).
expect_count(\+between(3,2,_),1).
expect_count((\+f(2),f(2.0),\+f(1.0)),1).
expect_count((findall(X-Y,(member(X,[1,2]),Y is X*2),L),L==[1-2,2-4]),1).
expect_count((findall(X-_,member(X,[1,2]),L),L=[_-A,_-B],A\==B),1).
expect_count((findall(X,X=f(X),[Y]),Y=f(Z),Z==Y),1).
expect_count((findall(X-1,X=f(X),[P]),P=Y-1,Y=f(Z),Z==Y),1).
expect_count((G=g(_),findall(G-X,member(X,[1]),[C-1]),C=g(V),var(V),G\==C),1).
