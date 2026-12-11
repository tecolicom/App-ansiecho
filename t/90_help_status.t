use strict;
use warnings;
use Test::More;

for my $opt ('-h', '--help') {
    my $out = qx{"$^X" -Ilib script/ansiecho $opt};
    is $? >> 8, 0, "status 0: ansiecho $opt";
}

done_testing;
