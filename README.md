# prolog-ex

Elixir does Prolog! PrologEx ist ein Prolog-System in Elixir auf der
BEAM: ISO-Prolog samt Korrigenda, dazu Module, Coroutining, Tabling,
Bedingungen (`clpz`, `clpb`, `simplex`), Parallelität
(`library(concurrent)`, Linda), Streams, Sockets, HTTP, JSON, XML, CSV,
reguläre Ausdrücke und die Bibliotheken aus Scryer Prolog.

## Voraussetzung

Elixir 1.18.4 oder neuer auf Erlang/OTP 28 oder neuer. Keine weiteren
Abhängigkeiten.

## Loslegen

```sh
mix compile
mix prolog                                 # interaktiver Toplevel
mix prolog examples/demo.pl                # Datei laden, dann Toplevel
mix prolog examples/demo.pl -g main -q -g halt
./start_ex examples/demo.pl                # schneller Start, mit rlwrap
```

```prolog
?- append(X, Y, [1,2]).
X = [], Y = [1,2] ;
X = [1], Y = [2] ;
X = [1,2], Y = [].

?- use_module(library(clpz)), X #> 3, X #< 6, label([X]).
X = 4 ;
X = 5.
```

## Stand

- **Konformität:** Alle Tests aus der ISO-Norm und aus dem
  Konformitätsrahmen von Szabó/Szeredi bestehen; Logtalks Testsammlung:
  4134 bestanden, 73 fehlgeschlagen (bewusste Abweichungen und
  Erweiterungen anderer Systeme, siehe DEV_NOTES).
- **Tests:** gut 4 300 (`mix test`, `mix test --only slow`), dazu
  Fuzzer und Scryers eigene Testdateien.
- **Leistung:** SICStus-Benchmarks im Mittel etwa 6-mal langsamer als
  SWI-Prolog und 2- bis 3-mal langsamer als Scryer; ein JIT übersetzt
  deterministische Prädikate in BEAM-Code (`tak` schneller als SWI).

## Mehr

[DEV_NOTES.md](DEV_NOTES.md): alle Einzelheiten – Bibliotheken,
Abweichungen, Aufbau der Maschine, JIT, Messungen und ihre Geschichte.

## Lizenz

MIT, siehe [LICENSE](LICENSE).
