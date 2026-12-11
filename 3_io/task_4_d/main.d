import std.stdio;
import std.file;
import std.string;

void main() {
    string content = readText("rna.txt");
    string rna = content.strip().toUpper();
    string codon = "AUG";
    int count = 0;

    if (rna.length >= 3) {
        for (size_t i = 0; i <= rna.length - 3; i++) {
            if (rna[i .. i + 3] == codon) {
                count++;
            }
        }
    }

    writeln("РНК: ", rna);
    writeln("Количество стартовых кодонов AUG: ", count);
}
