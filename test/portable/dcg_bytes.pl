% Vorspann aus test/dcg_bytes_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
:- use_module(library(lists)).
:- use_module(library(bytes)).
:- use_module(library(dcg/bytes)).
:- use_module(library(dcgs)).
gif(W, H) --> "GIF89a", u16le(W), u16le(H).
gifv(V, W) --> "GIF", ( "87a", { V = 87 } ; "89a", { V = 89 } ), u16le(W), ... .
bl(B, L) :- bytes_list(B, L).
gifb(B) :- bytes_list(B, [0'G,0'I,0'F,0'8,0'9,0'a,64,1,200,0,1,2,3]).
png(Cs) --> [137,80,78,71,13,10,26,10], chunks(Cs).
chunks([T-Len|Cs]) --> u32be(Len), take(4, Tb), { bytes_latin1(Tb, Tc), atom_chars(T, Tc) },
   take(Len, _), u32be(_), !, chunks(Cs).
chunks([]) --> eos.
