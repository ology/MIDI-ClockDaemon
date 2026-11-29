package MIDI::ClockDaemon;

# ABSTRACT: Frobnicate Universes

our $VERSION = '0.0100';

use strict;
use warnings;

=head1 NAME

MIDI::ClockDaemon - Frobnicate Universes

=head1 SYNOPSIS

  use MIDI::ClockDaemon ();

  $foo = MIDI::ClockDaemon::foo();

=head1 DESCRIPTION

C<MIDI::ClockDaemon> frobnicates universes.

=cut

=head1 FUNCTIONS

=head2 foo

  $foo = MIDI::ClockDaemon::foo();

Foo!

=cut

sub foo {
    my (%args) = @_;
    my $foo ||= 'bar';
    return $foo;
}

1;
__END__

=head1 SEE ALSO

L<Another::Module>

L<http://somewhere>

=cut
