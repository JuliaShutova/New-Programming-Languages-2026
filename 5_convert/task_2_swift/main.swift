let dna = "ACGTACGT"
var binary = ""

for nucleotide in dna {
    switch nucleotide {
    case "A": binary += "00"
    case "C": binary += "01"
    case "G": binary += "10"
    case "T": binary += "11"
    default: break
    }
}

print("ДНК: \(dna)")
print("Бинарный код: \(binary)")
