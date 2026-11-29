% Erwartungen aus test/clpz_prims_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(clpz:interval(3,3,D),[D],[[[3]]]).
expect(clpz:interval(5,1,D),[D],[[[]]]).
expect(clpz:interval(sup,sup,D),[D],[[[]]]).
expect(clpz:empty_domain(D),[D],[[[]]]).
expect(clpz:singleton_domain([3],V),[V],[[3]]).
expect(clpz:domain_remove([3],3,D),[D],[[[]]]).
expect(clpz:domain_num_elements([],N),[N],[[0]]).
expect(clpz:list_to_domain([],D),[D],[[[]]]).
expect_count(clpz:singleton_domain([],_),0).
expect_count(clpz:is_domain([]),1).
expect_count(clpz:is_domain([5,3]),0).
expect_count(clpz:is_domain(foo),0).
expect_count(clpz:is_domain(_),0).
expect_count(clpz:domain_infimum([],_),0).
expect_count(clpz:domain_subdomain([],[]),0).
expect_error(clpz:domain_remove(_,3,_),instantiation_error).
expect_error(clpz:domain_remove(foo,3,_),type_error(clpz_domain,foo)).
expect_error(clpz:domain_remove(empty,3,_),type_error(clpz_domain,empty)).
expect_error(clpz:domain_remove(from_to(1,5),3,_),type_error(clpz_domain,from_to(1,5))).
