#!/usr/bin/perl
# fm-features-v1.pl - reads `git cat-file --batch` output of .md blobs on stdin; counts YAML frontmatter features.
use strict; use warnings;
my (%c, %ex); my $n=0;
binmode STDIN;
while (my $hdr = <STDIN>) {
  my ($sha,$type,$size) = split ' ', $hdr; my $buf=''; read(STDIN,$buf,$size); <STDIN>;
  $n++;
  next unless $buf =~ /\A---\r?\n(.*?)\r?\n(?:---|\.\.\.)\s*\r?\n/s; my $fm=$1; $c{has_fm}++;
  my %f;
  for my $l (split /\n/, $fm) {
    $f{tab}=1 if $l =~ /^\t/ || $l =~ /^ +\t/;
    $f{block_scalar}=1 if $l =~ /:\s*[|>][+-]?\d*\s*(#.*)?$/;
    $f{anchor_alias}=1 if $l =~ /(^|[\s:\[,-])[&*][A-Za-z0-9_-]+/ && $l !~ /^\s*#/;
    $f{flow_map}=1 if $l =~ /:\s*\{/ || $l =~ /^\s*-\s*\{/;
    $f{flow_seq}=1 if $l =~ /:\s*\[/;
    $f{flow_unclosed}=1 if ($l =~ /:\s*\[[^\]]*$/) || ($l =~ /:\s*\{[^}]*$/);
    $f{dq}=1 if $l =~ /:\s*"/ || $l =~ /^\s*-\s*"/;
    $f{sq}=1 if $l =~ /:\s*'/ || $l =~ /^\s*-\s*'/;
    $f{multiline_plain}=1 if $l =~ /^\s+[^\s#:-][^:]*$/ && $l !~ /^\s+- /;
    $f{doc_marker_inside}=1 if $l =~ /^---/;
    $f{tag}=1 if $l =~ /:\s*!!?\w/;
    $f{complex_key}=1 if $l =~ /^\s*\?\s/;
    my $ind = ($l =~ /^( *)\S/) ? length($1) : 0; $f{deep}=1 if $ind >= 16;
    $f{comment}=1 if $l =~ /^\s*#/;
  }
  for (keys %f) { $c{$_}++; $ex{$_} //= $sha; }
}
print "md_files=$n\n"; printf "%-18s %6d  e.g. %s\n", $_, $c{$_}, ($ex{$_}//'-') for sort keys %c;
