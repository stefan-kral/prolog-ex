% Erwartungen aus test/dcg_bytes_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect_count((gifb(B),phrase_bytes(gif(_,_),B)),0).
expect_count((bytes_fill(255,120,X),bytes_utf8(E,[8364,121]),bytes_concat(X,E,B),phrase_bytes((seq(L),[_]),B,R,[as(utf8)]),length(L,_),nth0(255,L,_),bytes_length(R,_)),1).
expect_error((bytes_list(B,[255]),phrase_bytes((seq(_),eos),B,_,[as(utf8)])),representation_error(character)).
expect_error((bytes_list(B,[71]),phrase_bytes(seq(_),B,_,[as(foo)])),domain_error(oneof([codes,latin1,utf8]),foo)).
expect_error(phrase_bytes(seq(_),foo),type_error(bytes,foo)).
expect_error(phrase_bytes(seq(_),_),instantiation_error).
expect_error((bytes_list(B,[1]),phrase_bytes(take(-1,_),B,_)),domain_error(not_less_than_zero,-1)).
