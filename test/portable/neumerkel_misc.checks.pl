% Erwartungen aus test/neumerkel_misc_test.exs, erzeugt von tools/portable/export.exs –
% nicht von Hand ändern. Prüfer: test/programs/runner.pl
expect(current_op(P,T,'|'),[P,T],[[1105,xfy]]).
expect_error((read_term_from_atom('1__000',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 2: Operator erwartet (bei __000)')).
expect_error((read_term_from_atom('1 000',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 3: Operator erwartet (bei 0)')).
expect_error((read_term_from_atom('f(a|b)',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 4: , oder ) erwartet (bei |)')).
expect_error((read_term_from_atom('f(a|b,c)',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 4: , oder ) erwartet (bei |)')).
expect_error((read_term_from_atom('f(|)',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 3: Term erwartet (bei |)')).
expect_error((read_term_from_atom('f((|))',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 4: Term erwartet (bei |)')).
expect_error((read_term_from_atom('[|]',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 2: Term erwartet (bei |)')).
expect_error((read_term_from_atom('[a|b|c]',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 5: ] erwartet (bei |)')).
expect_error((read_term_from_atom('[a|b,c]',T,[]),write_canonical(T)),syntax_error('Zeile 1, Spalte 5: ] erwartet (bei ,)')).
