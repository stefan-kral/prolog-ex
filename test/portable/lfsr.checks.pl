% Erwartungen aus test/lfsr_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(lfsr_make(12345,16,S),[S],[[st(12345,16,0,16)]]).
expect(lfsr_make(1,6,S),[S],[[st(1,6,0,8)]]).
expect(lfsr_make(1,4,7,S),[S],[[st(1,4,0,7)]]).
expect((lfsr_make(1,2,S),alle(S,L)),[S,L],[[st(1,2,0,2),[2,3,1]]]).
expect((lfsr_make(1,2,1,S),alle(S,L)),[S,L],[[st(1,2,0,1),[3,2,1]]]).
expect((lfsr_make(1,1,S),alle(S,L)),[S,L],[[st(1,1,0,1),[1]]]).
expect_count((lfsr_make(1,4,S0),lfsr_next(S0,_,S1),lfsr_next(S1,_,_)),1).
expect_count(lfsr_done(st(1,4,15,4)),1).
expect_count(lfsr_done(st(1,4,14,4)),0).
expect_count(lfsr_next(st(1,4,15,4),_,_),0).
expect_count(forall(between(1,14,N),(voll(1,N,d),voll(1,N,1))),1).
expect_count((voll(77,10,1003),voll(5,12,1000003),voll(3,8,2)),1).
expect_count((lfsr_make(5,168,S),lfsr_next(S,X,_),X>0,X<2^168),1).
expect_error(lfsr_make(1,169,_),domain_error(lfsr_bits,169)).
expect_error(lfsr_make(1,0,_),domain_error(lfsr_bits,0)).
expect_error(lfsr_make(0,4,_),domain_error(lfsr_seed,0)).
expect_error(lfsr_make(16,4,_),domain_error(lfsr_seed,16)).
expect_error(lfsr_make(1,4,3,_),domain_error(lfsr_step,3)).
expect_error(lfsr_make(1,4,0,_),domain_error(lfsr_step,0)).
expect_error(lfsr_make(_,4,_),instantiation_error).
expect_error(lfsr_make(a,4,_),type_error(integer,a)).
expect_error(lfsr_next(foo,_,_),type_error(lfsr,foo)).
expect_error(lfsr_next(st(1,169,0,1),_,_),type_error(lfsr,st(1,169,0,1))).
expect_error(lfsr_done(_),instantiation_error).
