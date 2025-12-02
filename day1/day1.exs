#!/usr/bin/env elixir

defmodule Day1 do
  @input_file "day1/input.txt"

  def read_lines do
    @input_file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.split_at(&1, 1))
    |> Enum.to_list()
  end

  def solve_puzzle_one(lines, start_value) do
    {_final_value, count} = Enum.reduce(lines, {start_value, 0}, fn {direction, value_str}, {acc, count} ->
      value = String.to_integer(value_str)

      new_value = case direction do
        "R" -> rem(acc + value, 100)
        "L" -> rem(acc - value + 100, 100)
      end

      new_count = if new_value == 0, do: count + 1, else: count

      {new_value, new_count}
    end)

    count
  end

  def solve_puzzle_two(lines, start_value) do
    {_final_index, count} = Enum.reduce(lines, {start_value, 0}, fn {direction, value_str}, {index, count} ->
      value = String.to_integer(value_str)

      # Calculate step based on direction
      step = case direction do
        "R" -> value
        "L" -> -value
      end

      # Get distance until next 0
      dist = if index == 0 do
        100
      else
        if step > 0, do: 100 - index, else: index
      end

      raw_index = index + step
      new_index = case rem(raw_index, 100) do
        x when x < 0 -> x + 100
        x -> x
      end

      abs_step = abs(step)
      new_count = if abs_step >= dist do
        count + 1 + div(abs_step - dist, 100)
      else
        count
      end

      {new_index, new_count}
    end)

    count
  end
end


{read_time, lines} = :timer.tc(fn -> Day1.read_lines() end)
IO.puts("Read time: #{read_time / 1_000_000}s")

{solve_one_time, result_one} = :timer.tc(fn -> Day1.solve_puzzle_one(lines, 50) end)
IO.puts("Puzzle one result: #{result_one}")
IO.puts("Puzzle one time: #{solve_one_time / 1_000_000}s")

{solve_two_time, result_two} = :timer.tc(fn -> Day1.solve_puzzle_two(lines, 50) end)
IO.puts("Puzzle two result: #{result_two}")
IO.puts("Puzzle two time: #{solve_two_time / 1_000_000}s")
IO.puts("Total time: #{(read_time + solve_one_time + solve_two_time) / 1_000_000}s")
