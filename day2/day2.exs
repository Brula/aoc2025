defmodule Day2 do
  @input_file "day2/input.txt"
  @strict_regex ~r/^(?=(\d{1,})\1+$)(\d{1,})\2+$/

  def read_ranges do
    @input_file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.flat_map(&String.split(&1, ","))
    |> Stream.map(fn str ->
      [first, last] = String.split(str, "-")
      {first, last}
    end)
    |> Enum.to_list()
  end

  def solve_puzzle_one(values, sum_of_invalid_values) do
    values
    |> Stream.reject(
      fn
        {first, last} ->
          rem(String.length(first), 2) == 1 && rem(String.length(last), 2) == 1 && String.length(first) == String.length(last)
      end
    )
    |> Stream.flat_map(fn {first, last} ->
      first_int = String.to_integer(first)
      last_int = String.to_integer(last)
      Stream.map(first_int..last_int, &Integer.to_string/1)
    end)
    |> Stream.reject(fn value -> rem(String.length(value), 2) == 1 end)
    |> Enum.reduce(sum_of_invalid_values, fn value, acc ->
      len = String.length(value)
      half = Kernel.div(len, 2)
      {first, last} = String.split_at(value, half)
      if first == last, do: acc + String.to_integer(value), else: acc
    end)
  end

  def solve_puzzle_two(values, sum_of_invalid_values) do
    values
    |> Stream.flat_map(fn {first, last} ->
      first_int = String.to_integer(first)
      last_int = String.to_integer(last)
      Stream.map(first_int..last_int, &Integer.to_string/1)
    end)
    |> Stream.filter(fn value -> match_pattern(value) end)
    |> Enum.reduce(sum_of_invalid_values, fn value, acc ->
      acc + String.to_integer(value)
    end)
  end

  defp match_pattern(bin) when is_binary(bin) do
    Regex.match?(@strict_regex, bin)
  end
end

{read_time, values} = :timer.tc(fn -> Day2.read_ranges() end)
IO.puts("Read time: #{read_time / 1_000_000}s")

{solve_time, result} = :timer.tc(fn -> Day2.solve_puzzle_one(values, 0) end)
IO.puts("Result: #{result}")
IO.puts("Solve time: #{solve_time / 1_000_000}s")
IO.puts("Total time: #{(read_time + solve_time) / 1_000_000}s")


{solve_two_time, result_two} = :timer.tc(fn -> Day2.solve_puzzle_two(values, 0) end)
IO.puts("Result two: #{result_two}")
IO.puts("Solve two time: #{solve_two_time / 1_000_000}s")
IO.puts("Total time: #{(read_time + solve_time + solve_two_time) / 1_000_000}s")
