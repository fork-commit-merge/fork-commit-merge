#!/usr/bin/perl
# Perl - Easy

use strict;
use warnings;

print "Enter a string: ";
my $input = <STDIN>;
if (defined $input) {
    chomp $input;
    print scalar reverse($input), "\n";
}
