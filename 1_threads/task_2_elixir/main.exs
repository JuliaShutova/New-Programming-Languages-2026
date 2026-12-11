defmodule DnaMutator do
  @bases ["A", "C", "G", "T"]

  def mutate_sequence(seq, prob) do
    seq
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.reduce({[], %{}}, fn {base, idx}, {chars, stats} ->
      if :rand.uniform() < prob do
        new_base = Enum.random(List.delete(@bases, base))
        {[new_base | chars], Map.update(stats, idx, 1, &(&1 + 1))}
      else
        {[base | chars], stats}
      end
    end)
    |> then(fn {chars, stats} -> {chars |> Enum.reverse() |> Enum.join(), stats} end)
  end

  def run(sequences, prob) do
    tasks =
      Enum.map(sequences, fn seq ->
        Task.async(fn -> mutate_sequence(seq, prob) end)
      end)

    results = Enum.map(tasks, &Task.await/1)

    total_stats =
      Enum.reduce(results, %{}, fn {_mutated, stats}, acc ->
        Map.merge(acc, stats, fn _pos, v1, v2 -> v1 + v2 end)
      end)

    {Enum.map(results, &elem(&1, 0)), total_stats}
  end
end

sequences = [
  "ATGCGCTAGC",
  "ATGCGCTAGC",
  "ATGCGCTAGC",
  "ATGCGCTAGC"
]

{mutated, stats} = DnaMutator.run(sequences, 0.25)
IO.puts("Мутированные последовательности:")
Enum.each(mutated, &IO.puts/1)
IO.puts("\nСтатистика замен по позициям (индекс => количество):")
IO.inspect(stats)
