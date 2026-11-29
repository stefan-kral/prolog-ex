% Erwartungen aus test/rational_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(X=1r3,[X],[[1r3]]).
expect(X= -1r3,[X],[[-1r3]]).
expect(X= -1r3,[X],[[-1r3]]).
expect(X=2,[X],[[2]]).
expect(X=1r3,[X],[[1r3]]).
expect(X=3,[X],[[3]]).
expect(X=0,[X],[[0]]).
expect(X=1000r3,[X],[[1000r3]]).
expect((X= - (1r3),X=..L),[X,L],[[- (1r3),[-,1r3]]]).
expect(term_to_atom(1r3,A),[A],[['1r3']]).
expect(atom_number('3r4',N),[N],[[3r4]]).
expect(atom_number(A,-3r4),[A],[['-3r4']]).
expect(number_codes(N,[45,51,114,52]),[N],[[-3r4]]).
expect(current_op(P,T,rdiv),[P,T],[[400,yfx]]).
expect(X is 1 rdiv 3,[X],[[1r3]]).
expect(X is 1r3+1r6,[X],[[1r2]]).
expect(X is 1r3*3,[X],[[1]]).
expect(X is 1r3-1r3,[X],[[0]]).
expect(X is 1r3/2,[X],[[1r6]]).
expect(X is 2/1r3,[X],[[6]]).
expect(X is -8 rdiv 6,[X],[[-4r3]]).
expect(X is 1 rdiv 3 rdiv 2,[X],[[1r6]]).
expect(X is 1r3+0.5,[X],[[0.8333333333333333]]).
expect(X is 1r3*1.0,[X],[[0.3333333333333333]]).
expect((X is - (1r3),Y is abs(-1r3),Z is sign(-1r3)),[X,Y,Z],[[-1r3,1r3,-1]]).
expect((X is 1r3^3,Y is 2r3** -2,Z is -1r2^3),[X,Y,Z],[[1r27,9r4,-1r8]]).
expect(X is 1r3**0.5,[X],[[0.5773502691896257]]).
expect((X is max(1r3,1r4),Y is min(1r3,0.3),Z is max(1r3,0.3)),[X,Y,Z],[[1r3,0.3,1r3]]).
expect((X is floor(-7r2),Y is ceiling(-7r2),Z is truncate(-7r2)),[X,Y,Z],[[-4,-3,-3]]).
expect((X is round(-7r2),Y is round(7r2),Z is integer(-7r2),W is integer(7r2)),[X,Y,Z,W],[[-3,4,-4,4]]).
expect((X is float(1r3),Y is float(10^30 rdiv 3)),[X,Y],[[0.3333333333333333,3.333333333333333e29]]).
expect(X is sqrt(9r4),[X],[[1.5]]).
expect((X is numerator(3r4),Y is denominator(3r4),Z is denominator(5),W is numerator(-6)),[X,Y,Z,W],[[3,4,1,-6]]).
expect((X is rational(0.1),Y is rationalize(0.1)),[X,Y],[[3602879701896397r36028797018963968,1r10]]).
expect((X is rational(0.5),Y is rational(-2.0),Z is rationalize(3)),[X,Y,Z],[[1r2,-2,3]]).
expect(X is rationalize(0.3333333333333333),[X],[[1r3]]).
expect(current_prolog_flag(prefer_rationals,F),[F],[[false]]).
expect((X is 1/3,Y is 2** -1),[X,Y],[[0.3333333333333333,0.5]]).
expect((X=1r3,X<1),[X],[[1r3]]).
expect((rational(3r4,N,D),rational(5,N5,D5)),[N,D,N5,D5],[[3,4,5,1]]).
expect((functor(T,1r3,0),functor(1r3,N,A)),[T,N,A],[[1r3,1r3,0]]).
expect(X=..[1r3],[X],[[1r3]]).
expect(msort([b,1r3,0.9,f(x),Z,2,-1r2,1,1r2,0.1],L),[Z,L],[[V_1,[V_1,0.1,0.9,-1r2,1r3,1r2,1,2,b,f(x)]]]).
expect(sort([1r2,1r2,1r2,1r3],L),[L],[[[1r3,1r2]]]).
expect(msort([3r2,1,2,5r4,7r5,4r3,10r7,13r9],L),[L],[[[1,5r4,4r3,7r5,10r7,13r9,3r2,2]]]).
expect(sort(0,@>=,[1r2,1r3,1,2r3],L),[L],[[[1,2r3,1r2,1r3]]]).
expect(keysort([1r2-a,1r3-b,1-c,1r3-d],L),[L],[[[1r3-b,1r3-d,1r2-a,1-c]]]).
expect(compare(O,1r3,0.9),[O],[[>]]).
expect(compare(O,1r3,1),[O],[[<]]).
expect(compare(O,1r3,1r3),[O],[[=]]).
expect(setof(X,member(X,[1r2,1r3,1r2,0.5]),L),[X,L],[[_,[0.5,1r3,1r2]]]).
expect((X=f(1r3,Y),X=f(Z,2)),[X,Y,Z],[[f(1r3,2),2,1r3]]).
expect(copy_term(g(Y,1r3),Z),[Y,Z],[[_,g(_,1r3)]]).
expect(catch(throw(f(1r3)),B,true),[B],[[f(1r3)]]).
expect((dif(X,1r3),X=1r2),[X],[[1r2]]).
expect((subsumes_term(1r3,1r3),unify_with_occurs_check(X,1r3)),[X],[[1r3]]).
expect(atom_length('1r3',L),[L],[[3]]).
expect((sum_list([1r2,1r3,1r6],S),max_list([1r2,1r3],M)),[S,M],[[1,1r2]]).
expect_count(atom_number('1r0',_),0).
expect_count((1r3<1r2,1r2>1r3,1r3=<1r3,1r3=:=1r3,1r3=\=1r2),1).
expect_count((1r3<1,1>1r3,1r3<0.34,0.3<1r3,1r2=:=0.5),1).
expect_count((number(1r3),atomic(1r3),rational(1r3),rational(2),nonvar(1r3),ground(f(1r3))),1).
expect_count(integer(1r3),0).
expect_count(float(1r3),0).
expect_count(compound(1r3),0).
expect_count(callable(1r3),0).
expect_count(rational(0.5),0).
expect_count(rational(0.5,_,_),0).
expect_count((1r3@<a,1r3==1r3,1r3\==1r2,f(1r3)@<f(1r2)),1).
expect_count(1r3=1r3,1).
expect_count(1r3=1r2,0).
expect_count(1r3=0.3333333333333333,0).
expect_count((dif(X,1r3),X=1r3),0).
expect_count((term_hash(1r3,H1),term_hash(1r3,H2),term_hash(1r2,H3),H1==H2,H1\==H3),1).
expect_count((fast_term_serialized(f(1r3,-7r2),S),fast_term_serialized(T,S),T==f(1r3,-7r2)),1).
expect_error(read_term_from_atom('1r0',_,[]),syntax_error('Zeile 1, Spalte 1: Bruch mit Nenner 0')).
expect_error(read_term_from_atom('1r',_,[]),syntax_error('Zeile 1, Spalte 2: Operator erwartet (bei r)')).
expect_error(read_term_from_atom('1.5r3',_,[]),syntax_error('Zeile 1, Spalte 4: Operator erwartet (bei r3)')).
expect_error(number_codes(_,[49,114,48]),syntax_error(illegal_number)).
expect_error(_ is numerator(0.5),type_error(rational,0.5)).
expect_error(_ is 1r3//2,type_error(integer,1r3)).
expect_error(_ is 7r2 mod 2,type_error(integer,7r2)).
expect_error(_ is msb(1r3),type_error(integer,1r3)).
expect_error(_ is 1 rdiv 0.5,type_error(rational,0.5)).
expect_error(_ is 1r2 rdiv 0,evaluation_error(zero_divisor)).
expect_error(_ is 1r2/0,evaluation_error(zero_divisor)).
expect_error(_ is 0** -1r2,evaluation_error(undefined)).
expect_error(call(1r3),type_error(callable,1r3)).
expect_error(length(_,1r3),type_error(integer,1r3)).
expect_error(format([126,100],[1r3]),type_error(integer,1r3)).
