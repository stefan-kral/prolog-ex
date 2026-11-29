% Erwartungen aus test/number_theory_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(next_prime(-10,P),[P],[[2]]).
expect(next_prime(2,P),[P],[[3]]).
expect(next_prime(13,P),[P],[[17]]).
expect(prev_prime(3,P),[P],[[2]]).
expect(prev_prime(1000000,P),[P],[[999983]]).
expect(primes_between(10,5,L),[L],[[[]]]).
expect(primes_between(14,16,L),[L],[[[]]]).
expect(factorize(1,F),[F],[[[]]]).
expect(factorize(360,F),[F],[[[2-3,3-2,5-1]]]).
expect(prime_factors(360,F),[F],[[[2,2,2,3,3,5]]]).
expect(factorize(9973,F),[F],[[[9973-1]]]).
expect(factorize(19946,F),[F],[[[2-1,9973-1]]]).
expect(factorize(600851475143,F),[F],[[[71-1,839-1,1471-1,6857-1]]]).
expect(fzx(10007^5,F),[F],[[[10007-5]]]).
expect(fzx(1000003^2*1000033,F),[F],[[[1000003-2,1000033-1]]]).
expect(fzx(2^67-1,F),[F],[[[193707721-1,761838257287-1]]]).
expect(fzx((2^31-1)*(2^61-1),F),[F],[[[2147483647-1,2305843009213693951-1]]]).
expect(fzx(999999000001*999999999989,F),[F],[[[999999000001-1,999999999989-1]]]).
expect(fzx(2^64*3^40*1000000007^3,F),[F],[[[2-64,3-40,1000000007-3]]]).
expect(divisors(1,D),[D],[[[1]]]).
expect(divisors(360,D),[D],[[[1,2,3,4,5,6,8,9,10,12,15,18,20,24,30,36,40,45,60,72,90,120,180,360]]]).
expect(totient(1,T),[T],[[1]]).
expect(totient(360,T),[T],[[96]]).
expect(totient(9973,T),[T],[[9972]]).
expect(factorial(0,F),[F],[[1]]).
expect(factorial(20,F),[F],[[2432902008176640000]]).
expect(binomial(10,3,B),[B],[[120]]).
expect(binomial(10,0,B),[B],[[1]]).
expect(binomial(10,11,B),[B],[[0]]).
expect(binomial(10,-1,B),[B],[[0]]).
expect(binomial(0,0,B),[B],[[1]]).
expect(binomial(100,50,B),[B],[[100891344545564193334812497256]]).
expect(isqrt(0,R),[R],[[0]]).
expect(isqrt(17,R),[R],[[4]]).
expect(iroot(1000,3,R),[R],[[10]]).
expect(iroot(999,3,R),[R],[[9]]).
expect(iroot(5,1,R),[R],[[5]]).
expect(mod_inverse(3,7,I),[I],[[5]]).
expect(mod_inverse(-3,7,I),[I],[[2]]).
expect(mod_inverse(5,1,I),[I],[[0]]).
expect(jacobi(1001,9907,J),[J],[[-1]]).
expect(jacobi(19,45,J),[J],[[1]]).
expect(jacobi(5,15,J),[J],[[0]]).
expect(jacobi(-1,7,J),[J],[[-1]]).
expect(e(expmod(3,3,0,_),E/_),[E],[[evaluation_error(zero_divisor)]]).
expect(e(expmod(3,-1,7,_),E),[E],[[domain_error(not_less_than_zero,-1)/(expmod/4)]]).
expect(X is getbit(10,1),[X],[[1]]).
expect(X is getbit(10,2),[X],[[0]]).
expect(e(_ is getbit(1,-1),E/_),[E],[[type_error(not_less_than_zero,-1)]]).
expect(catch(X is getbit(1.0,1),error(E,_),true),[X,E],[[_,type_error(integer,1.0)]]).
expect(e(bit_is_set(1,-1),E),[E],[[domain_error(not_less_than_zero,-1)/(bit_is_set/2)]]).
expect(e(bit_is_set(a,1),E),[E],[[type_error(integer,a)/(bit_is_set/2)]]).
expect(e(bit_is_set(1,_),E),[E],[[instantiation_error/(bit_is_set/2)]]).
expect(e(is_prime(_),E),[E],[[instantiation_error/(is_prime/1)]]).
expect(e(is_prime(a),E),[E],[[type_error(integer,a)/(is_prime/1)]]).
expect(e(is_prime(7.0),E),[E],[[type_error(integer,7.0)/(is_prime/1)]]).
expect(e(next_prime(1+1,_),E),[E],[[type_error(integer,1+1)/(next_prime/2)]]).
expect(e(factorize(0,_),E),[E],[[domain_error(not_less_than_one,0)/(factorize/2)]]).
expect(e(prime_factors(-4,_),E),[E],[[domain_error(not_less_than_one,-4)/(prime_factors/2)]]).
expect(e(factorial(-1,_),E),[E],[[domain_error(not_less_than_zero,-1)/(factorial/2)]]).
expect(e(binomial(-1,0,_),E),[E],[[domain_error(not_less_than_zero,-1)/(binomial/3)]]).
expect(e(binomial(3,x,_),E),[E],[[type_error(integer,x)/(binomial/3)]]).
expect(e(isqrt(-1,_),E),[E],[[domain_error(not_less_than_zero,-1)/(isqrt/2)]]).
expect(e(iroot(8,0,_),E),[E],[[domain_error(not_less_than_one,0)/(iroot/3)]]).
expect(e(mod_inverse(3,0,_),E),[E],[[domain_error(not_less_than_one,0)/(mod_inverse/3)]]).
expect(e(jacobi(3,8,_),E),[E],[[domain_error(odd,8)/(jacobi/3)]]).
expect(e(primes_between(_,5,_),E),[E],[[instantiation_error/(primes_between/3)]]).
expect_count((findall(N,(between(-5,20000,N),is_prime(N)),L),primes_between(-5,20000,L),length(L,2262)),1).
expect_count((findall(N,(between(0,3000,N),slow_prime(N)),L),primes_between(0,3000,L)),1).
expect_count((primes_between(1,100000,L),length(L,9592),last(L,99991)),1).
expect_count((member(N,[2047,3277,4033,4681,8321,15841,29341,42799,49141,52633,65281,561,1105,1729,2465,2821,6601,8911,5459,5777,10877,16109,18971,22499,3215031751,3825123056546413051,318665857834031151167461,1018081,994009,1018080]),is_prime(N)),0).
expect_count((member(E,[31,61,89,107,127,521,607]),N is 2^E-1,\+is_prime(N)),0).
expect_count((N is 2^67-1,is_prime(N)),0).
expect_count((N is 2^64+13,is_prime(N)),1).
expect_count(is_prime(1),0).
expect_count(is_prime(-7),0).
expect_count(is_prime(2),1).
expect_count((N is 2^64,next_prime(N,P),P-N=:=13),1).
expect_count(prev_prime(2,_),0).
expect_count((N is 2^64,prev_prime(N,P),N-P=:=59),1).
expect_count((H is 4*10^12,L is H-3000,primes_between(L,H,Ps),findall(N,(between(L,H,N),is_prime(N)),Ps),length(Ps,K),K>50),1).
expect_count((L is 5*10^12,H is L+2000,primes_between(L,H,Ps),findall(N,(between(L,H,N),is_prime(N)),Ps)),1).
expect_count(forall(between(1,3000,N),fz_ok(N)),1).
expect_count(forall(between(0,200,K),(N is 10^15+K*7919,fz_ok(N))),1).
expect_count((factorial(3000,F),fac_ref(3000,F)),1).
expect_count((N is 10^100,isqrt(N,R),R=:=10^50),1).
expect_count((N is 10^100-1,isqrt(N,R),R=:=10^50-1),1).
expect_count((N is 3^333,iroot(N,333,3),M is N-1,iroot(M,333,2)),1).
expect_count(mod_inverse(2,4,_),0).
expect_count(forall((member(B,[-7,-1,0,1,2,3,10,123456789]),member(E,[0,1,2,3,7,100,1001]),member(M,[-13,-2,-1,1,2,7,1000,18446744073709551629])),(expmod(B,E,M,R),ref_expmod(B,E,M,1,R))),1).
expect_count((N is 2^127-1,E is N-1,expmod(3,E,N,1)),1).
expect_count(forall((member(N0,[0,1,5,-1,-6,576460752303423487,-576460752303423488,7^4000,- (7^4000),2^200,- (2^200),2^200-1,- (2^200)+1]),N is N0,M is max(msb(abs(N)+1)+70,70),between(0,M,K)),(X is getbit(N,K),Y is N>>K/\1,X==Y,(bit_is_set(N,K)->X==1;X==0))),1).
expect_count(bit_is_set(10,3),1).
expect_count(bit_is_set(10,0),0).
expect_count((N is 2^128+1,catch(call_with_time_limit(0.3,factorize(N,_)),E,true),E==time_limit_exceeded),1).
