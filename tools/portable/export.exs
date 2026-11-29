# Tabellen der Tests als portable Erwartungen für test/programs/runner.pl:
#
#   MIX_ENV=test mix run tools/portable/export.exs [test/x_test.exs ...]
#
# Je Testdatei mit Tabellen {Anfrage, Erwartung} (PrologEx.TableCase) zwei
# Dateien in test/portable: NAME.pl (der Vorspann aus setup_all: geladene
# Bibliotheken und Programmtext) und NAME.checks.pl (expect/3,
# expect_count/2, expect_first/3, expect_error/2, expect_throw/2).
#
# Übernommen wird eine Zeile nur, wenn sie in PrologEx so ausgeht wie in
# der Tabelle verlangt (TableCase.matches?/2), nichts ausgibt und keine
# Seiteneffekte hat (Flags, Operatoren, Datenbank: nach dem Text der
# Anfrage). Die Erwartung selbst kommt aus PrologEx (gen.pl): alle
# Lösungen, die erste, der Fehler. Am Ende lädt das Skript Prüfer,
# Vorspann und Erwartungen wie test/program_battery_test.exs und wirft
# hinaus, was dann nicht stimmt. Antworten mit Restbedingungen (clpz,
# dif, freeze) oder zyklischen Termen und Ausgaben ({:out, ...}) bleiben
# draußen.

Code.require_file("test/test_helper.exs")

defmodule Px.Rec do
  @moduledoc false
  # was setup_all lädt, der Reihe nach
  def read_terms(r, text), do: rec({:text, text}, PrologEx.Reader.read_terms(r, text))
  def read_terms(r, text, o), do: rec({:text, text}, PrologEx.Reader.read_terms(r, text, o))
  def db(r, libs), do: rec({:libs, libs}, PrologEx.TableCase.db(r, libs))
  def libs(db), do: rec({:libs, ["lists", "apply"]}, PrologEx.TestLibs.libs(db))
  def use_library(db, l), do: rec({:libs, [l]}, PrologEx.use_library(db, l))

  defp rec(x, v) do
    Process.put(:px_rec, [x | Process.get(:px_rec, [])])
    v
  end
end

defmodule Px.Stub do
  @moduledoc false
  # was setup_all sonst noch ruft
  def on_exit(_), do: :ok
end

defmodule Px.Export do
  @moduledoc false
  alias PrologEx.{Reader, TableCase}

  @out "test/portable"
  @runner "test/programs/runner.pl"
  @gen "tools/portable/gen.pl"
  # Anfragen mit Seiteneffekten über die Anfrage hinaus
  @effects ~r/\b(assert[az]?|retract(all)?|abolish|op|set_prolog_flag|b_setval|nb_setval|set_input|set_output|open|close|see|seen|tell|told|consult|ensure_loaded|use_module|load_files|recorda|recordz|erase|flag|set_stream|char_conversion|bb_put|halt)\s*\(/
  # je Zeile höchstens so lange
  @row_ms 10_000

  def main(files) do
    files = if files == [], do: Path.wildcard("test/*_test.exs"), else: files
    File.mkdir_p!(@out)

    stats =
      for f <- Enum.sort(files), s = export(f), s != nil, do: s

    IO.puts("\n#{Enum.sum(Enum.map(stats, & &1.kept))} Erwartungen in #{length(stats)} Dateien")
  end

  defp export(file) do
    src = File.read!(file)

    name = file |> Path.basename("_test.exs")

    with {:t, true} <- {:t, src =~ "TableCase"},
         {:ok, ast} <- Code.string_to_quoted(src),
         {:scan, {aliases, attrs, setup}} <- {:scan, scan(ast)},
         {env, rows} = rows(attrs),
         {:rows, rows} when rows != [] <- {:rows, rows ++ inline(ast, env)},
         {:ok, db, rec} <- run_setup(aliases, subst(setup, env)) do
      do_export(file, name, db, rec, rows)
    else
      {:t, _} -> nil
      why -> IO.puts("#{name}: übergangen (#{inspect(why, limit: 3)})") && nil
    end
  end

  # Aliase, Modulattribute (der Reihe nach) und der Rumpf von setup_all
  defp scan({:defmodule, _, [_, [do: {:__block__, _, body}]]}) do
    Enum.reduce(body, {[], [], nil}, fn
      {:alias, _, _} = a, {as, ats, s} -> {[a | as], ats, s}
      {:@, _, [{n, _, [v]}]}, {as, ats, s} when is_atom(n) -> {as, ats ++ [{n, v}], s}
      {:setup_all, _, [[do: b]]}, {as, ats, _} -> {as, ats, b}
      _, acc -> acc
    end)
  end

  defp scan(_), do: nil

  # Zeilen aus allen Attributen, die Listen von {Text, Erwartung} sind
  defp rows(attrs) do
    {env, rows} =
      Enum.reduce(attrs, {%{}, []}, fn {n, v}, {env, rows} ->
        case safe_eval(subst(v, env)) do
          {:ok, val} ->
            env = Map.put(env, n, Macro.escape(val))
            new = if is_list(val), do: Enum.filter(val, &row?/1), else: []
            {env, rows ++ new}

          :error ->
            {env, rows}
        end
      end)

    {env, Enum.uniq(rows)}
  end

  # @name durch den Wert des Attributs ersetzen
  defp subst(nil, _), do: nil

  defp subst(ast, env) do
    Macro.prewalk(ast, fn
      {:@, _, [{m, _, nil}]} = x -> Map.get(env, m, x)
      x -> x
    end)
  end

  # Zeilen aus "for {q, e} <- [...]" irgendwo im Modul (auf oberster
  # Ebene um test, oder in einem Test)
  defp inline(ast, env) do
    {_, lists} =
      Macro.prewalk(ast, [], fn
        {:for, _, [{:<-, _, [_, list]} | _]} = x, acc when is_list(list) -> {x, [list | acc]}
        x, acc -> {x, acc}
      end)

    for list <- Enum.reverse(lists),
        {:ok, val} <- [safe_eval(subst(list, env))],
        is_list(val),
        row <- val,
        row?(row),
        do: row
  end

  defp row?({q, e}) when is_binary(q), do: kind(e) != nil
  defp row?(_), do: false

  defp kind(:fails), do: :count0
  defp kind(true), do: :count1
  defp kind(:succeeds), do: :count1
  defp kind({:error, p}) when is_binary(p), do: :error
  defp kind({:first, l}) when is_list(l), do: :first
  defp kind(l) when is_list(l) and l != [], do: if(Enum.all?(l, &is_binary/1), do: :all)
  defp kind(_), do: nil

  defp safe_eval(ast) do
    {v, _} = Code.eval_quoted(ast)
    {:ok, v}
  rescue
    _ -> :error
  end

  # setup_all mit Px.Rec statt Reader.read_terms, TableCase.db, ...
  defp run_setup(_, nil), do: :error

  defp run_setup(aliases, body) do
    body =
      Macro.prewalk(body, fn
        {{:., m, [{:__aliases__, _, a}, f]}, m2, args} = x ->
          case {List.last(a), f} do
            {:Reader, :read_terms} -> {{:., m, [Px.Rec, :read_terms]}, m2, args}
            {:TableCase, :db} -> {{:., m, [Px.Rec, :db]}, m2, args}
            {:TestLibs, :libs} -> {{:., m, [Px.Rec, :libs]}, m2, args}
            {:PrologEx, :use_library} -> {{:., m, [Px.Rec, :use_library]}, m2, args}
            _ -> x
          end

        x ->
          x
      end)

    Process.delete(:px_rec)
    stub = quote(do: import(Px.Stub))
    {res, _} = Code.eval_quoted({:__block__, [], [stub | Enum.reverse(aliases)] ++ [body]})
    kw = if match?({:ok, _}, res), do: elem(res, 1), else: res

    case kw do
      kw when is_list(kw) ->
        if Keyword.has_key?(kw, :db),
          do: {:ok, kw[:db], Enum.reverse(Process.get(:px_rec, []))},
          else: {:setup, :kein_db}

      _ ->
        {:setup, :kein_db}
    end
  rescue
    e -> {:setup, Exception.message(e) |> String.slice(0, 120)}
  end

  defp do_export(file, name, db, rec, rows) do
    {:ok, r} = Reader.start_link()
    Reader.put_current(r)
    gen = File.read!(@gen)
    {gdb, []} = PrologEx.Consult.load(db, Reader.read_terms(r, gen))

    facts =
      for {q, e} <- rows, not (q =~ @effects), f = fact(r, db, gdb, q, e), f != nil, do: f

    prelude = prelude(rec)
    kept = validate(name, prelude, facts)
    write(file, name, prelude, kept)
    IO.puts("#{name}: #{length(kept)} von #{length(rows)} Zeilen")
    %{kept: length(kept)}
  end

  defp fact(r, db, gdb, q, e) do
    task =
      Task.async(fn ->
        try do
          Reader.put_current(r)
          flags = Process.get(:prolog_ex_flags)
          ops = Process.get(:prolog_ex_ops)

          with {"", res} = actual <- TableCase.run(r, db, q),
               true <- TableCase.matches?(e, actual),
               true <- keep_answers?(e, res),
               true <- same_state?(flags, ops) do
            gen(r, gdb, q, kind(e))
          else
            _ -> nil
          end
        rescue
          _ -> nil
        catch
          _, _ -> nil
        end
      end)

    case Task.yield(task, @row_ms) || Task.shutdown(task, :brutal_kill) do
      {:ok, f} -> f
      _ -> nil
    end
  rescue
    _ -> nil
  end

  # höchstens 4 Antworten (TableCase.run nimmt 5: dann vielleicht mehr)
  defp keep_answers?(e, {:answers, as}) when is_list(e), do: length(as) < 5
  defp keep_answers?(_, _), do: true

  defp same_state?(flags, ops) do
    f1 = Process.get(:prolog_ex_flags) |> Kernel.||(%{}) |> Map.delete("double_quotes")
    f0 = (flags || %{}) |> Map.delete("double_quotes")
    f0 == f1 and Process.get(:prolog_ex_ops) == ops
  end

  defp gen(r, gdb, q, kind) do
    qa = PrologEx.Writer.format({:atom, q}, quoted: true)
    [{:term, g, _}] = Reader.read_terms(r, "px_gen(#{qa}, #{kind}, A).")

    case PrologEx.query(gdb, g) |> Enum.take(1) do
      [ans] ->
        case ans["A"] do
          {:atom, text} -> text <> "."
          _ -> nil
        end

      [] ->
        nil
    end
  rescue
    _ -> nil
  end

  defp prelude(rec) do
    Enum.map_join(rec, "\n", fn
      {:libs, libs} -> Enum.map_join(libs, "\n", &":- use_module(library(#{&1})).")
      {:text, t} -> String.trim_trailing(t)
    end)
  end

  # Prüfer, Vorspann und Erwartungen laden; was nicht stimmt, hinaus
  defp validate(name, prelude, facts, round \\ 1) do
    {:ok, r} = Reader.start_link()

    task =
      Task.async(fn ->
        Reader.put_current(r)
        dir = Path.join(System.tmp_dir!(), "px_portable")
        File.mkdir_p!(dir)
        file = Path.join(dir, name <> ".pl")
        File.write!(file, Enum.join([File.read!(@runner), prelude | ordered(facts)], "\n") <> "\n")
        PrologEx.put_db(%{})

        msgs =
          ExUnit.CaptureIO.capture_io(:stderr, fn ->
            {:ok, _} = PrologEx.Consult.load_file(file)
          end)

        db = PrologEx.current_db() |> PrologEx.use_library("lists")

        q =
          "findall(E, checks_expectation(E), Es), " <>
            "findall(I, (nth1(I, Es, E), check_failure(E, _)), Ix)."

        [{:term, g, _}] = Reader.read_terms(r, q)
        [ans] =
          PrologEx.query(db, g)
          |> Enum.take(1)
          |> Enum.map(&PrologEx.format_answer(&1, PrologEx.query_var_names(g)))

        ix = Regex.run(~r/Ix = \[([0-9,]*)\]/, ans, capture: :all_but_first) || [""]
        {msgs, ix |> hd() |> String.split(",", trim: true) |> Enum.map(&String.to_integer/1)}
      end)

    {msgs, bad} = Task.await(task, :infinity)
    if msgs != "", do: IO.puts("#{name}: Meldungen beim Laden:\n#{msgs}")
    ord = ordered(facts)
    bad = MapSet.new(bad)
    kept = for {f, i} <- Enum.with_index(ord, 1), not MapSet.member?(bad, i), do: f

    cond do
      MapSet.size(bad) == 0 -> kept
      round < 3 -> validate(name, prelude, kept, round + 1)
      true -> raise "#{name}: nach 3 Runden noch #{MapSet.size(bad)} falsche Erwartungen"
    end
  end

  # in der Reihenfolge von checks_expectation/1 (runner.pl): je Prädikat
  @order ~w(expect expect_count expect_first expect_error expect_throw)
  defp ordered(facts) do
    Enum.sort_by(Enum.with_index(facts), fn {f, i} ->
      p = f |> String.split("(", parts: 2) |> hd()
      {Enum.find_index(@order, &(&1 == p)), i}
    end)
    |> Enum.map(&elem(&1, 0))
  end

  defp write(file, name, prelude, facts) do
    head = fn what ->
      "% #{what} aus #{file}, erzeugt von tools/portable/export.exs –\n" <>
        "% nicht von Hand ändern. Prüfer: test/programs/runner.pl\n"
    end

    File.write!(Path.join(@out, name <> ".pl"), head.("Vorspann") <> prelude <> "\n")

    File.write!(
      Path.join(@out, name <> ".checks.pl"),
      head.("Erwartungen") <> Enum.join(ordered(facts), "\n") <> "\n"
    )
  end
end

Px.Export.main(System.argv())
System.halt(0)
