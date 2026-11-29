% Erwartungen aus test/neumerkel_variable_names_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect_error(write_term(T,[quoted(true),variable_names([_=T])]),instantiation_error).
expect_error((N=T,write_term(T,[quoted(true),variable_names([N=T])])),instantiation_error).
expect_error((N=7,write_term(T,[quoted(true),variable_names([N=T])])),domain_error(write_option,variable_names([7=_]))).
expect_error((N=1+2,write_term(T,[quoted(true),variable_names([N=T])])),domain_error(write_option,variable_names([1+2=_]))).
expect_error((N='$VAR'(9),write_term(T,[quoted(true),variable_names([N=T])])),domain_error(write_option,variable_names(['$VAR'(9)=_]))).
expect_error((T=a,write_term(T,[quoted(true),variable_names([_=T])])),instantiation_error).
expect_error(write_term(_,[variable_names(_)]),instantiation_error).
expect_error((VN_list=1,write_term(_,[variable_names(VN_list)])),domain_error(write_option,variable_names(1))).
expect_error((VN_list=[[]],write_term(_,[variable_names(VN_list)])),domain_error(write_option,variable_names([[]]))).
expect_error((VN_list=non_list,write_term(_,[variable_names(VN_list)])),domain_error(write_option,variable_names(non_list))).
expect_error((VN_list=[T='T'|non_list],write_term(T,[variable_names(VN_list)])),domain_error(write_option,variable_names([_='T'|non_list]))).
expect_error((VN_list=['T'=T|_],write_term(T,[variable_names(VN_list)])),instantiation_error).
expect_error((VN_list=['T'=T|non_list],write_term(T,[variable_names(VN_list)])),domain_error(write_option,variable_names(['T'=_|non_list]))).
expect_error((VN_list=[T-'T'],write_term(T,[variable_names(VN_list)])),domain_error(write_option,variable_names([_-'T']))).
expect_error((VN_list=[_,a],write_term(_,[variable_names(VN_list)])),instantiation_error).
expect_error((VN_list=[a,_],write_term(_,[variable_names(VN_list)])),domain_error(write_option,variable_names([a,_]))).
expect_error((VN_list=[a|_],write_term(_,[variable_names(VN_list)])),instantiation_error).
expect_error((VN_list=[i=i,7=i],write_term(_,[variable_names(VN_list)])),domain_error(write_option,variable_names([i=i,7=i]))).
expect_error((VN_list=[_,_],write_term(_,[variable_names(VN_list)])),instantiation_error).
expect_error(write_term(_,[quoted(true),variable_names([_=_])]),instantiation_error).
