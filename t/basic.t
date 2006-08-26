#!/usr/bin/perl

use strict;
use warnings;

use File::Temp;
use File::Spec;

use Test::MockObject;

my %mocks;
my @mocks;

{
    package MockDelegate;
    use base qw/Class::Accessor::Fast/;
    BEGIN { __PACKAGE__->mk_accessors(qw/session expires flash/) };

    sub flush { }
}

use Catalyst::Plugin::Session::Test::Store (
    backend => "Delegate",
    config  => {
        get_delegate => sub {
            my ( $model, $id ) = @_;
            warn "model: $model";
            
            return $mocks{$id} || do {
                my $mock = MockDelegate->new({});

                push @mocks, $mock;
                $mocks{$id} = $mock;
            }
        },
    },
);

