% Erwartungen aus test/pcre_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(re_matchsub('(\\w+)@(\\w+)','mail: jan@swi',S),[S],[[[0-'jan@swi',1-jan,2-swi]]]).
expect(re_matchsub('(?<date>(?<year_I>(?:\\d\\d)?\\d\\d)-(?<month_I>\\d\\d)-(?<day_I>\\d\\d))','2017-04-20',S),[S],[[[0-'2017-04-20',date-'2017-04-20',day-20,month-4,year-2017]]]).
expect(re_matchsub('(?<n_A>\\d+)',x12,S),[S],[[[0-'12',n-'12']]]).
expect(re_matchsub('(?<n_A>\\d+)',[120,49,50],S),[S],[[[0-[49,50],n-'12']]]).
expect(re_matchsub('(?<n_S>\\d+)',[120,49,50],S),[S],[[[0-[49,50],n-[49,50]]]]).
expect(re_matchsub('(?<v_T>\\w+\\(\\w+\\))','x foo(Bar) y',S),[S],[[[0-'foo(Bar)',v-foo(_)]]]).
expect(re_matchsub('(?<n_R>b+)',äabbc,S),[S],[[[0-bb,n-(2-2)]]]).
expect(re_matchsub('b+'/r,äabbbc,S),[S],[[[0-(2-3)]]]).
expect(re_matchsub('b+',äabbbc,S,[capture_type(range)]),[S],[[[0-(2-3)]]]).
expect(re_matchsub('\\w+'/t,'foo(X)',S),[S],[[[0-foo]]]).
expect(re_matchsub('\\d+'/t,'x 42',S),[S],[[[0-42]]]).
expect(re_matchsub(b,abc,S,[capture_type(chars)]),[S],[[[0-[b]]]]).
expect(re_matchsub(b,abc,S,[capture_type(codes)]),[S],[[[0-[98]]]]).
expect(re_matchsub(b,abc,S,[capture_type(atom)]),[S],[[[0-b]]]).
expect(re_matchsub('(x)?b',ab,S),[S],[[[0-b]]]).
expect(re_matchsub('(?<a>x)|(?<b>y)',y,S),[S],[[[0-y,b-y]]]).
expect(re_matchsub('(?<n>a)\\k<n>',aa,S),[S],[[[0-aa,n-a]]]).
expect(re_matchsub('[[:alpha:]](?<x>\\d)',a1,S),[S],[[[0-a1,x-'1']]]).
expect(re_matchsub('\\((?<x>a)','(a',S),[S],[[[0-'(a',x-a]]]).
expect(re_matchsub('\\Q(\\E(?<x>a)','(a',S),[S],[[[0-'(a',x-a]]]).
expect(re_matchsub('[\\]](?<x>a)',']a',S),[S],[[[0-']a',x-a]]]).
expect(re_matchsub('[]](?<x>a)',']a',S),[S],[[[0-']a',x-a]]]).
expect(re_matchsub('[^]](?<x>a)',ba,S),[S],[[[0-ba,x-a]]]).
expect(re_matchsub('(?#(x)(?<x>a)',a,S),[S],[[[0-a,x-a]]]).
expect(re_matchsub('[(](a)(?<x>b)','(ab',S),[S],[[[0-'(ab',1-a,x-b]]]).
expect(re_matchsub('[](](?<x>a)','(a',S),[S],[[[0-'(a',x-a]]]).
expect(re_matchsub('[^](](?<x>a)',ba,S),[S],[[[0-ba,x-a]]]).
expect(re_matchsub('[[:alpha:](](?<x>\\d)','(1',S),[S],[[[0-'(1',x-'1']]]).
expect(re_matchsub('\\Q(\\E(a)(?<x>b)','(ab',S),[S],[[[0-'(ab',1-a,x-b]]]).
expect(re_matchsub('# (b)\n(?<x>a)'/x,a,S),[S],[[[0-a,x-a]]]).
expect(re_matchsub('(?<n>c)(?|(a)|(b))(x)',cbx,S),[S],[[[0-cbx,1-c,2-b,3-x,n-c]]]).
expect(re_matchsub('(?i)(a)(?<x>b)',ab,S),[S],[[[0-ab,1-a,x-b]]]).
expect(re_matchsub(' (?<x>a) # (b)'/x,a,S),[S],[[[0-a,x-a]]]).
expect(re_matchsub('(*UTF)(a)(?<x>b)',ab,S),[S],[[[0-ab,1-a,x-b]]]).
expect(re_matchsub([40,63,39,120,39,97,41,40,63,80,60,121,62,98,41,40,99,41],abc,S),[S],[[[0-abc,3-c,x-a,y-b]]]).
expect(re_matchsub('(?<=a)(?<x>b)',ab,S),[S],[[[0-b,x-b]]]).
expect(re_matchsub('(a)(?<x>b)',ab,S,[auto_capture(false)]),[S],[[[0-ab,x-b]]]).
expect(re_matchsub('(?x) (?<x>a) # (b)',a,S),[S],[[[0-a,1-a,x-a]]]).
expect(re_matchsub('(?|(a)|(b))(?<n>c)',bc,S),[S],[[[0-bc,1-b,2-c,n-c]]]).
expect(re_foldl(zaehle,a,aap,0,N,[]),[N],[[2]]).
expect(re_foldl(sammle,'(?<z_I>\\d+)',a1b22c333,[],L,[]),[L],[[[[0-'333',z-333],[0-'22',z-22],[0-'1',z-1]]]]).
expect(re_foldl(zaehle,x,aap,0,N,[]),[N],[[0]]).
expect(re_split('a+',abaac,L),[L],[[['',a,b,aa,c]]]).
expect(re_split(':\\s*'/n,'Age: 33',L),[L],[[['Age',': ',33]]]).
expect(re_split(/,'/home//jan',L),[L],[[['',/,home,/,'',/,jan]]]).
expect(re_split(x,abc,L),[L],[[[abc]]]).
expect(re_split(x,'',L),[L],[[['']]]).
expect(re_split('',ab,L),[L],[[['','',a,'',b,'','']]]).
expect(re_split('\\s+'/a,[97,32,98],L),[L],[[[a,' ',b]]]).
expect(re_replace(a,x,abab,R),[R],[[xbab]]).
expect(re_replace(a/g,x,abab,R),[R],[[xbxb]]).
expect(re_replace('.',$$,abc,R),[R],[['$bc']]).
expect(re_replace('.'/g,\\,ab,R),[R],[[\\]]).
expect(re_replace('(a)(b)','\\2\\1',abc,R),[R],[[bac]]).
expect(re_replace('(\\w+)'/g,'<\\{1}>','ab cd',R),[R],[['<ab> <cd>']]).
expect(re_replace('(\\w+)'/g,'<${1}>','ab cd',R),[R],[['<ab> <cd>']]).
expect(re_replace('(\\w+)'/g,'<$1>','ab cd',R),[R],[['<ab> <cd>']]).
expect(re_replace('(?<y_I>\\d+)-(?<m_I>\\d+)-(?<d_I>\\d+)'/g,'$d.$m.${y}','2017-04-20, 2026-11-01',R),[R],[['20.4.2017, 1.11.2026']]).
expect(re_replace('(a)?b'/g,'[\\1]','ab b',R),[R],[['[a] []']]).
expect(re_replace(''/g,-,ab,R),[R],[['-a-b-']]).
expect(re_replace(x,y,abc,R),[R],[[abc]]).
expect(re_replace(b/a,x,[97,98,99],R),[R],[[axc]]).
expect(re_replace(b/s,x,abc,R),[R],[[axc]]).
expect((re_replace(b,x,[97,98,99],R),atom_codes(A,R)),[R,A],[[[97,120,99],axc]]).
expect(re_replace(b,x,[97,98,99],R,[capture_type(atom)]),[R],[[axc]]).
expect(re_compile('a+b'/im,R,[greedy(false)]),[R],[['$regex'('a+b',[caseless(true),greedy(false),multiline(true)])]]).
expect(re_compile('a+b',R,[caseless(true),caseless(false)]),[R],[['$regex'('a+b',[caseless(true)])]]).
expect(re_compile('a+b',R,[caseless(false),greedy(true),capture_type(string)]),[R],[['$regex'('a+b',[])]]).
expect(re_compile(a/a,R,[]),[R],[['$regex'(a,[capture_type(atom)])]]).
expect(re_compile(a,R,[start(1)]),[R],[['$regex'(a,[])]]).
expect((re_compile(a,R,[]),re_compile(R,R2,[caseless(true)])),[R,R2],[['$regex'(a,[]),'$regex'(a,[])]]).
expect((re_compile(a/i,R,[]),re_match(R,'A')),[R],[['$regex'(a,[caseless(true)])]]).
expect((re_compile(a/i,R,[]),re_match(R,'A',[caseless(false)])),[R],[['$regex'(a,[caseless(true)])]]).
expect((re_compile(a/a,R,[]),re_matchsub(R,[97],S)),[R,S],[['$regex'(a,[capture_type(atom)]),[0-a]]]).
expect((re_compile('(?<x>a)',R,[]),copy_term(R,R2),re_matchsub(R2,a,S)),[R,R2,S],[['$regex'('(?<x>a)',[]),'$regex'('(?<x>a)',[]),[0-a,x-a]]]).
expect(re_config(unicode(B)),[B],[[true]]).
expect(findall(K,(re_config(T),functor(T,K,_)),Ks),[K,T,Ks],[[_,_,[version,unicode,utf8,unicode_properties,jit]]]).
expect_count(re_match('^needle'/i,'Needle in a haystack'),1).
expect_count(re_match(x,abc),0).
expect_count(re_match('^b','a\nb'),0).
expect_count(re_match('^b'/m,'a\nb'),1).
expect_count(re_match('a.b','a\nb'),0).
expect_count(re_match('a.b'/s,'a\nb'),1).
expect_count(re_match('a b'/x,ab),1).
expect_count(re_match('^b','a\r\nb',[multiline(true),newline(crlf)]),1).
expect_count(re_match('^a',a,[bol(false)]),0).
expect_count(re_match('^a',a,[bol(true)]),1).
expect_count(re_match('a$',a,[eol(true)]),1).
expect_count(re_match('x*',abc,[empty(true)]),1).
expect_count(re_match('^b','a\rb',[multiline(true)]),0).
expect_count(re_match('^b','a\rb',[multiline(true),newline(cr)]),1).
expect_count(re_match('^b','a\rb',[multiline(true),newline2(anycrlf)]),1).
expect_count(re_match('a\\Rb','a\r\nb',[bsr(anycrlf)]),1).
expect_count(re_match('a\\Rb','a\x85\b'),1).
expect_count(re_match('a\\Rb','a\x85\b',[bsr(anycrlf)]),0).
expect_count(re_match('a$',a,[eol(false)]),0).
expect_count(re_match('x*',abc,[empty(false)]),0).
expect_count(re_match('x*',abc),1).
expect_count(re_match(b,abc,[anchored(true)]),0).
expect_count(re_match(b,abc,[start(1),anchored(true)]),1).
expect_count(re_match(ä,äb,[start(1)]),0).
expect_count(re_match(b,äb,[start(1),anchored(true)]),1).
expect_count(re_match(b,ab,[start(10)]),0).
expect_count(re_match('^\\w+$',äöü),0).
expect_count(re_match('^\\w+$',äöü,[ucp(true)]),1).
expect_count(re_match('a+?$',aaa,[greedy(false)]),1).
expect_count(re_match(a,'A',[caseless(true),caseless(false)]),1).
expect_count(re_match(a,'A',[caseless(false),caseless(true)]),0).
expect_count(re_match(a/i,'A',[caseless(false)]),1).
expect_count(re_match(a,a,[optimise(true),jit(false),utf_check(true)]),1).
expect_count(re_matchsub(x,abc,_),0).
expect_count(re_match('$regex'('a+b',[caseless(true)]),'AAB'),1).
expect_count(re_match('$regex'(a,[]),a),1).
expect_count((re_config(version(V)),atom(V)),1).
expect_count(re_config(foo(_)),0).
expect_count(re_config(foo),0).
expect_count((re_flush,re_match(a,a)),1).
expect_error(re_match(_,a),instantiation_error).
expect_error(re_match(a,_),instantiation_error).
expect_error(re_match(a,f(x)),type_error(text,f(x))).
expect_error(re_match(f(x),a),type_error(text,f(x))).
expect_error(re_match(a,1),type_error(text,1)).
expect_error(re_match(a,[a|_]),instantiation_error).
expect_error(re_match(a,[a|b]),type_error(text,[a|b])).
expect_error(re_match(a,[a,1]),type_error(text,[a,1])).
expect_error(re_match(a,[a,_]),instantiation_error).
expect_error(re_match(a,[ab]),type_error(text,[ab])).
expect_error(re_match(a,[-1]),type_error(text,[-1])).
expect_error(re_match(a/_,a),instantiation_error).
expect_error(re_match(a/q,a),domain_error(re_flag,q)).
expect_error(re_match(a/1,a),type_error(text,1)).
expect_error(re_match('a(b',ab),syntax_error('missing closing parenthesis at 3')).
expect_error(re_match('(a+)+$',aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab),resource_error(match_limit)).
expect_error(re_match(a,a,foo),type_error(list,foo)).
expect_error(re_match(a,a,[a|_]),instantiation_error).
expect_error(re_match(a,a,_),instantiation_error).
expect_error(re_match(a,a,[_]),instantiation_error).
expect_error(re_match(a,a,[foo(1)]),domain_error(re_option,foo(1))).
expect_error(re_match(a,a,[foo]),domain_error(re_option,foo)).
expect_error(re_match(a,a,[compat(javascript)]),domain_error(re_option,compat(javascript))).
expect_error(re_match(a,a,[caseless(maybe)]),type_error(bool,maybe)).
expect_error(re_match(a,a,[caseless(_)]),instantiation_error).
expect_error(re_match(a,a,[newline(foo)]),domain_error(re_option,newline(foo))).
expect_error(re_match(a,a,[newline(1)]),domain_error(re_option,newline(1))).
expect_error(re_match(a,a,[capture_type(foo)]),domain_error(re_option,capture_type(foo))).
expect_error(re_match(a,a,[start(-1)]),domain_error(not_less_than_zero,-1)).
expect_error(re_match(a,a,[start(x)]),type_error(integer,x)).
expect_error(re_split(a/i,'A',_),domain_error(re_flag,i)).
expect_error(re_replace('(?<x>a)','\\1',abc,_),existence_error(re_group,1)).
expect_error(re_replace(a,'$nope',abc,_),existence_error(re_group,nope)).
expect_error(re_replace(a/i,x,abc,_),domain_error(re_flag,i)).
expect_error(re_replace(a,_,abc,_),instantiation_error).
expect_error(re_compile(a/g,_,[]),domain_error(re_flag,g)).
expect_error(re_compile('a(',_,[]),syntax_error('missing closing parenthesis at 2')).
expect_error(re_match('$regex'(a,[multiline(true),caseless(true)]),a),domain_error(regex,'$regex'(a,[multiline(true),caseless(true)]))).
expect_error(re_match('$regex'(a,[caseless(false)]),a),domain_error(regex,'$regex'(a,[caseless(false)]))).
expect_error(re_match('$regex'(a,[caseless(true),caseless(true)]),a),domain_error(regex,'$regex'(a,[caseless(true),caseless(true)]))).
expect_error(re_match('$regex'(a,[start(1)]),a),domain_error(regex,'$regex'(a,[start(1)]))).
expect_error(re_match('$regex'(a,[foo]),a),domain_error(regex,'$regex'(a,[foo]))).
expect_error(re_match('$regex'(a,[caseless(_)]),a),domain_error(regex,'$regex'(a,[caseless(_)]))).
expect_error(re_match('$regex'(a,x),a),domain_error(regex,'$regex'(a,x))).
expect_error(re_match('$regex'(a,[_|_]),a),domain_error(regex,'$regex'(a,[_|_]))).
expect_error(re_match('$regex'(f(x),[]),a),domain_error(regex,'$regex'(f(x),[]))).
expect_error(re_match('$regex'([97],[]),a),domain_error(regex,'$regex'([97],[]))).
expect_error(re_match('$regex'(_,[]),a),domain_error(regex,'$regex'(_,[]))).
expect_error(re_match('$regex'('a(',[]),a),syntax_error('missing closing parenthesis at 2')).
expect_error(re_match('$regex'(a,[])/i,a),type_error(text,'$regex'(a,[]))).
