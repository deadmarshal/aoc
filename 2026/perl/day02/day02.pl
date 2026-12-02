#!/usr/bin/env perl
# https://adventofcode.com/2026/day/2
use strict;
use warnings;

die "Usage: $0 input.txt\n" unless @ARGV == 1 && -f $ARGV[0];

my %color = (r => 0,o => 1,y => 2,g => 3,b => 4,v => 5);
my @order = qw(r o y g b v);

sub dist{
  my ($pos,$t) = @_;
  my $d = ($t - $pos) % 6;
  $d += 6 if $d <= 0;
  $d
}

open my $fh,'<',$ARGV[0] or die "Can't open $ARGV[0]: $!";
local $/;
my $data = <$fh>;
close $fh;
my @program = ($data =~ /([roygbv])/g);

# Part 1:
{
  my ($sum,$pos) = (0,0);
  for my $ch(@program){
    my $t = $color{$ch};
    $sum += dist($pos, $t);
    $pos = $t;
  }
  print "Part1: $sum\n";
}

# Part 2:
{
  my %count;
  $count{$_}++ for @program;
  
  my ($sum,$pos) = (0,0);
  my $remaining = scalar @program;
  
  while($remaining > 0){
    my ($best_ch,$best_d) = (undef,-1);
    for my $c(@order){
      next unless $count{$c} && $count{$c} > 0;
      my $d = dist($pos,$color{$c});
      if($d > $best_d){
	($best_ch,$best_d) = ($c,$d);
      }
    }
    $sum += $best_d;
    $pos  = $color{$best_ch};
    $count{$best_ch}--;
    $remaining--;
  }
  print "Part2: $sum\n";
}

# Part1: 3546
# Part2: 5761

