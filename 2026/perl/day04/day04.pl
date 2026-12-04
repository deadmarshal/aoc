#!/usr/bin/env perl
# https://adventofcode.com/2026/day/4
use strict;
use warnings;
use Set::Scalar;

die "Usage: $0 input.txt\n" unless @ARGV == 1 && -f $ARGV[0];

my @arr;

sub process{
  my ($filename) = @_;
  open my $fh,'<',$filename or die "Can't open file: $!";
  while(<$fh>){
    chomp;
    push @arr,$_;
  }
  close $fh;
}

sub helper{
  my ($s) = @_;
  foreach my $d(1..length($s)+1){
    my $ok = 1;
    my %have = map{$_ => Set::Scalar->new} 0..$d;
    foreach my $i(0..length($s)-1){
      $have{$i % $d}->insert(substr $s,$i,1);
    }
    while(my($k,$vs) = each %have){
      $vs->delete('?');
      $ok = 0 if($vs->size > 1);
    }
    return $d if $ok
  }
}

# TODO: part2 is so slow now, probably check why later.
sub solve{
  my ($part1,$part2) = (0,0);
  $part1 += helper $_ foreach(@arr);
  $part2 = helper(join '',@arr);
  ($part1,$part2)
}

process($ARGV[0]);
my ($part1,$part2) = solve;
print "Part1: $part1\n"; # 7874
print "Part2: $part2\n"; # 1772

