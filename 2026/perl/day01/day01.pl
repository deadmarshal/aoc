#!/usr/bin/env perl
# https://adventofcode.com/2026/day/1
use strict;
use warnings;
use List::Util qw(product);

die "Usage: $0 input.txt" unless @ARGV == 1 && $ARGV[0] =~ /\w+/;

my @arr;

sub process{
  my ($filename) = @_;
  open my $fh,'<',$filename or die "Can't open file: $!";
  while(<$fh>){
    push @arr,$1 if /(\d+)/
  }
  close $fh;
}

sub solve{
  my %h;
  $h{$_}++ foreach @arr;
  my @sorted = sort{$h{$a} <=> $h{$b}} keys %h;
  (product(@sorted[-3..-1]),product(@sorted[0..2]))
}

process($ARGV[0]);
my ($part1,$part2) = solve;
print "Part1: $part1\n"; # 64195560
print "Part2: $part2\n"; # 294123312

