# Elixir Style Guide

This guide includes the judgment-based rules. Rules enforced automatically by `mix format`, the Elixir compiler, or `.credo.exs` are omitted.

## Function Documentation

- **Add `@doc` to public functions.** For callback implementations, `@impl true` is sufficient.
- **Add a `#` comment to private functions (`defp`).**

## Expressions

- **Break long functions into logical paragraphs.** Use blank lines inside a function body to group related steps.
- **Prefer multiclause functions, `with`, and small helpers over nested branching.** Avoid nesting `if`, `case`, `cond`, or `receive` inside a branch so that each function handles one level of control flow. Use pattern matching and guards in function heads, `with` for chained steps that can fail, or private helpers for branch logic:

  ```elixir
  defp fetch_value(_source, remaining) when remaining <= 0, do: {:error, :timeout}

  defp fetch_value(source, remaining) do
    case Source.read(source, remaining) do
      {:ok, data} -> {:ok, data}
      :timeout -> {:error, :timeout}
    end
  end
  ```

- **Use `do:` for short single-line `if` and `unless` expressions.**

  ```elixir
  if some_condition, do: do_work()
  ```

- **Use `and`, `or`, and `not` for strictly Boolean checks.** Reserve `&&`, `||`, and `!` when an operand may be non-Boolean.

  ```elixir
  is_atom(name) and name != nil
  is_binary(task) or is_atom(task)
  line && line != 0
  file || "sample.exs"
  ```

## Naming

- **Keep acronyms and initialisms uppercase in `CamelCase` module names.** Write `SomeXML`, `HTTP`, and `RFC`, not `SomeXml`, `Http`, or `Rfc`.
- **End non-guard predicates with `?` and start guard-safe predicates with `is_`.** Use `?` rather than a prefix such as `has_` for Boolean functions not allowed in guards (for example, `cool?/1` or `leap?/1`). Use `is_` for Boolean checks allowed in guard clauses (for example, `defguard is_cool(var)`).
- **Avoid matching public and private function names.** Do not pair `def name` with `defp name` or `defp do_name`. Give the private function a descriptive name that reflects its role:

  ```elixir
  def sum(list), do: sum_total(list, 0)

  defp sum_total([], total), do: total
  defp sum_total([head | tail], total), do: sum_total(tail, head + total)
  ```

- **Avoid repeating fragments in module names and namespaces.** Prefer `Todo.Item` over `Todo.Todo` to improve clarity and prevent ambiguous aliases.

## Modules

- **Use one module per file.** Define an extra module in the same file only when the file's primary module uses it internally (such as in a test).
- **Alias `__MODULE__` when a shorter or clearer local name helps.** Use `alias __MODULE__, as: LocalName` when a module refers to itself.

## Documentation and Typespecs

- **Use Markdown heredocs for `@moduledoc` and `@doc`.** Structure examples under a `## Examples` heading with four-space-indented `iex>` doctests.
- **Name a module's primary type `t`.** For example, define a struct's typespec as `@type t :: %__MODULE__{...}`.

## Regular Expressions

- **Avoid regular expressions when simpler matching works.** Start with pattern matching and the `String` module:

  ```elixir
  <<?#, red::2-bytes, green::2-bytes, blue::2-bytes>> = color
  String.contains?(input, ["email", "password"])
  ```

- **Use noncapturing groups when the captured result is unused.**

  ```elixir
  ~r/(?:post|zip )code: (\d+)/
  ```

- **Use `\A` and `\z` to match the whole string.** With the `m` modifier, `^` and `$` match line boundaries; without `m`, `$` matches at the end of the string or before a trailing newline, as `\Z` always does.

## Exceptions

- **Capitalize Mix error messages.** Start messages passed to `Mix.raise/1` with an uppercase letter:

  ```elixir
  Mix.raise("Could not find dependency")
  ```

## Metaprogramming

- **Avoid needless metaprogramming.** Prefer plain functions and data structures unless macros provide a clear benefit.

## Testing

- **Put the expression under test on the left in ExUnit comparison assertions.** Place the expected value on the right:

  ```elixir
  assert actual_function(1) == true
  ```

  Reverse this only for pattern-match assertions, where Elixir requires the pattern on the left:

  ```elixir
  assert {:ok, expected} = actual_function(3)
  ```

## Credits

Some rules in this guide come from [The Elixir Style Guide](https://github.com/christopheradams/elixir_style_guide) and [Aleksei Magusev's Elixir Style Guide](https://github.com/lexmag/elixir-style-guide).
