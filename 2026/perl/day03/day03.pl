#!/usr/bin/env perl
# https://adventofcode.com/2026/day/3
use strict;
use warnings;
use Data::Show;

die "Usage: $0 input.txt\n" unless @ARGV == 1 && -f $ARGV[0];

open my $fh,'<',$ARGV[0] or die "Can't open $ARGV[0]: $!";
local $/;
my $data = <$fh>;
close $fh;
my @program = ($data =~ /([roygbv])/g);
show @program;

# Part 1:
{
  
}

# Part 2:
{
  
}

# Part1: 
# Part2: 

