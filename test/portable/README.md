# Portable Erwartungen

Die Tabellen der Tests von PrologEx (`test/*_test.exs`, Zeilen
`{Anfrage, Erwartung}`) als Prolog-Fakten – für jedes Prolog-System
lesbar. Je Testdatei:

- `NAME.pl` – der Vorspann: geladene Bibliotheken und Programmtext,
- `NAME.checks.pl` – die Erwartungen:

```prolog
expect(Ziel, Schablone, Lösungen).   % alle Lösungen, in Reihenfolge
expect_count(Ziel, N).               % Anzahl der Lösungen
expect_first(Ziel, Schablone, T).    % erste Lösung (none: keine)
expect_error(Ziel, Formal).          % wirft error(F, _), F Instanz von Formal
expect_throw(Ziel, Ball).            % wirft Ball
```

Prüfer: [`../programs/runner.pl`](../programs/runner.pl) (ISO, dazu
`findall/3` und `length/2`; Lösungen bis auf Variablennamen verglichen).
Laden: Prüfer, `NAME.pl`, `NAME.checks.pl` hintereinander, dann
`failures(Fs)` (oder `report`): `Fs = []`, wenn alles stimmt.

Gegenprobe in SWI-Prolog und Scryer:

```sh
DIR=test/portable sh test/programs/cross.sh [NAME…]
```

Viele Vorspanne laden Bibliotheken, die es so nur in PrologEx gibt
(`swi`, `iso_ext`, `bytes`, `pcre`, …); dort zeigt ein anderes System
eben, was fehlt oder anders ist.

Erzeugt von `tools/portable/export.exs` (`MIX_ENV=test mix run
tools/portable/export.exs`), nicht von Hand ändern. Übernommen sind nur
Zeilen, die in PrologEx wie verlangt ausgehen, nichts ausgeben und keine
Seiteneffekte haben; die Erwartung selbst kommt aus PrologEx, und das
Skript prüft jede am Ende noch einmal. Ohne Antworten mit
Restbedingungen (clpz, dif, freeze), zyklische Terme und Ausgaben.
