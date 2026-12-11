from algorithm import parallelize
from collections import List

fn main():
    var dna = String("ATGCGCTAGCGCTATGCGCTAGCGCTATGCGCTAGCGCT")
    var motif = String("GCG")
    var n = len(dna)
    var m = len(motif)
    var num_blocks = 4
    var block_size = (n + num_blocks - 1) // num_blocks

    var counts = List[Int](capacity=num_blocks)
    for _ in range(num_blocks):
        counts.append(0)

    @parameter
    fn search_block(block_id: Int):
        var start = block_id * block_size
        var end = min((block_id + 1) * block_size, n - m + 1)
        var local_hits = 0
        for i in range(start, end):
            var matched = True
            for j in range(m):
                if dna[i + j] != motif[j]:
                    matched = False
                    break
            if matched:
                local_hits += 1
        counts[block_id] = local_hits

    parallelize[search_block](num_blocks)

    var total = 0
    for i in range(num_blocks):
        print("Блок", i, "нашел совпадений:", counts[i])
        total += counts[i]
    print("Всего найдено мотивов", motif, ":", total)
