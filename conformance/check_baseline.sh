#!/bin/sh
# Vergleicht die Gesamtzeile von conformance/run.exs mit dem festgehaltenen
# Stand: sh conformance/check_baseline.sh ausgabe.txt conformance/baseline.txt
out=$1 base=$2
line=$(grep '^Gesamt:' "$out") || { echo "keine Gesamtzeile in $out"; exit 1; }
pass=$(echo "$line" | sed -E 's/.*Gesamt: ([0-9]+) bestanden.*/\1/')
fail=$(echo "$line" | sed -E 's/.* ([0-9]+) fehlgeschlagen.*/\1/')
want_pass=$(awk '$1 == "bestanden" {print $2}' "$base")
want_fail=$(awk '$1 == "fehlgeschlagen" {print $2}' "$base")
echo "bestanden $pass (mindestens $want_pass), fehlgeschlagen $fail (höchstens $want_fail)"
if [ "$pass" -lt "$want_pass" ] || [ "$fail" -gt "$want_fail" ]; then
  echo "Konformität schlechter als festgehalten"
  exit 1
fi
if [ "$pass" -gt "$want_pass" ] || [ "$fail" -lt "$want_fail" ]; then
  echo "besser als festgehalten: conformance/baseline.txt nachziehen"
fi
