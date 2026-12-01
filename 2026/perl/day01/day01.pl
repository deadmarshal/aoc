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
  my @descending = sort{$h{$b} <=> $h{$a}} keys %h;
  my @ascending = sort{$h{$a} <=> $h{$b}} keys %h;
  (product(@descending[0..2]),product(@ascending[0..2]))
}

process($ARGV[0]);
my ($part1,$part2) = solve();
printf "Part1: %d\n",$part1; # 64195560
printf "Part2: %d\n",$part2; # 294123312

