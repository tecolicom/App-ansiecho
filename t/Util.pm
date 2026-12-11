use v5.14;
use warnings;

use App::ansiecho;
use Command::Run;

sub ansiecho {
    my @argv = @_;
    my $result = Command::Run->new(
	command => [ sub { App::ansiecho->new->run(@argv) } ],
	stderr  => 'capture',
	)->run;
    { stdout => $result->{data}, stderr => $result->{error} };
}

1;
