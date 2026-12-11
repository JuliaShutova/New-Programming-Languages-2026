use strict;
use warnings;

my $filename = $ARGV[0] // 'sample.fasta';
open(my $fh, '<', $filename) or die "Не удалось открыть $filename: $!";

my $sequence = '';
while (my $line = <$fh>) {
    chomp $line;
    next if $line =~ /^>/;
    next if $line =~ /^\s*$/;
    $sequence .= $line;
}
close($fh);

print "Чистая последовательность:\n$sequence\n";
