# Texinfo module tester.

#########################

use strict;
use warnings;

use lib q(t);
use Testhelper;

my @tests;

for my $test (qw(longmenu partialmenus comments tindex environment
	         linebreak nested-conditionals)) {
    push @tests,
      {
        'format'  => 'texinfo',
        'input'   => "fmt/texinfo/$test.texi",
        'options' => '-o no-warn',
      };
}

push @tests,
  {
    'format'  => 'texinfo',
    'input'   => "fmt/texinfo/indices.texi",
    'options' => '-o no-warn -o type-as-context -o context_module=Locale::Po4a::Texinfo ',
  };

run_all_tests(@tests);
0;
