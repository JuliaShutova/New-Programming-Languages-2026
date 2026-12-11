function lcs(a::String, b::String)
    m, n = length(a), length(b)
    dp = zeros(Int, m + 1, n + 1)

    for i in 1:m
        for j in 1:n
            if a[i] == b[j]
                dp[i + 1, j + 1] = dp[i, j] + 1
            else
                dp[i + 1, j + 1] = max(dp[i, j + 1], dp[i + 1, j])
            end
        end
    end

    seq = Char[]
    i, j = m, n
    while i > 0 && j > 0
        if a[i] == b[j]
            push!(seq, a[i])
            i -= 1
            j -= 1
        elseif dp[i, j + 1] >= dp[i + 1, j]
            i -= 1
        else
            j -= 1
        end
    end

    return dp[m + 1, n + 1], String(reverse(seq))
end

dna1 = "AGGTABGC"
dna2 = "GXTXAYBGC"
len_lcs, subseq = lcs(dna1, dna2)
println("Длина LCS: ", len_lcs)
println("Подпоследовательность: ", subseq)
