#!/usr/bin/perl -w
use strict;
use Net::DNS;

#----------------------
# Author : JMON
# Date : 20111101
# Version : 2.2
# Check DNS Cluster IP
#----------------------

my $domain = $ARGV[0];
my $ip1 = $ARGV[1];
my $ip2 = $ARGV[2];
my $res = Net::DNS::Resolver->new;
my $a_query = $res->search($domain);
my @result;
my $grep;

#---------------------------------------
# Print Usage 
if (! $domain || ! $ip1 || ! $ip2 ) {
	print("\nUsage: ./check_dns-cluster.pl host.domaine.xx ip1 ip2\n");
	exit;
}

# Loop for A record in $domain
foreach my $rr ($a_query->answer) {
	next unless $rr->type eq "A";
	push(@result, $rr->address,"\n");
}

# Search $ip1 or $ip2 in query's result
$grep = grep { /$ip1/ || /$ip2/ } @result;

# Print result and return code
if ( $grep != 0 ) {
	print("Au moins une IP est dans le cluster\n");
	exit 0;
}
else 
	{
	print("Aucune des IP est dans ce cluster\n");
	exit 2;
}
