package MIDI::ClockDaemon;

# ABSTRACT: Real-time MIDI clock client/server

our $VERSION = '0.0100';

use v5.40;
use strictures 2;
use Carp qw(croak);
use IO::Async::Loop;
use IO::Async::Timer::Periodic;
use IO::Async::Socket;
use IO::Socket::INET;
use MIDI::RtMidi::Util qw(out_port);
use Moo;
use Socket qw(pack_sockaddr_in inet_aton);
use namespace::clean;
# TODO use Types

=head1 SYNOPSIS

  use MIDI::ClockDaemon ();

  my $c = MIDI::ClockDaemon->new(verbose => 1);

=head1 DESCRIPTION

A C<MIDI::ClockDaemon> is a real-time MIDI clock client/server.

=head1 ATTRIBUTES

=head2 bpm

  $bpm = $c->bpm;

Beats per minute.

Default: C<60>

=cut

has bpm => (
    is      => 'ro',
    isa     => sub { croak "$_[0] is not a valid bpm" unless $_[0] =~ /^\d+$/ && $_[0] > 0 },
    default => 60,
);

=head2 loop

  $loop = $c->loop;

An L<IO::Async::Loop> object.

=cut

has loop => (
    is      => 'rw',
    isa     => sub { croak "$_[0] is not a valid loop object" unless ref $_[0] eq 'IO::Async::Loop' },
    default => sub { IO::Async::Loop->new },
);

=head2 host

  $host = $c->host;

Where are we?

Default: C<127.0.0.1>

=cut

has host => (
    is      => 'ro',
    isa     => sub { croak "$_[0] is not a valid host name" unless $_[0] =~ /^[\d.]+$/ }, # TODO use IP type
    default => '127.0.0.1',
);

=head2 port_range

  $port_range = $c->port_range;

The range of 16 ports to use for broadcase/listening.

Default: C<9000 .. 9015>

=cut

has port_range => (
    is      => 'ro',
    isa     => sub { croak "$_[0] is not a valid port range" unless ref $_[0] eq 'ARRAY' },
    default => [9000 .. 9015],
);

=head2 ppqn

  $ppqn = $c->ppqn;

Pulses per quarter-note.

Default: C<24>

=cut

has ppqn => (
    is      => 'ro',
    isa     => sub { croak "$_[0] is not a whole number" unless $_[0] =~ /^\d+$/ && $_[0] > 0 },
    default => 24,
);

=head2 tick_interval

  $tick_interval = $c->tick_interval;

Computation: C<60 / ($bpm * $ppqn)>

Which is approximately 0.020833s at 120 BPM.

=cut

has tick_interval => (
    is => 'lazy',
);
sub _build_tick_interval {
  my ($self) = @_;
  return 60 / ($self->bpm * $self->ppqn);
}

=head2 verbose

  $verbose = $c->verbose;

Show progress.

=cut

has verbose => (
    is      => 'ro',
    isa     => sub { croak "$_[0] is not a boolean" unless $_[0] =~ /^[01]$/ },
    default => sub { 0 },
);

=head1 METHODS

=head2 new

  $x = MIDI::ClockDaemon->new(verbose => 1);

Create a new C<MIDI::ClockDaemon> object.

=for Pod::Coverage BUILD

=cut

1;
__END__

=head1 SEE ALSO

L<Moo>

L<https://en.wikipedia.org/wiki/MIDI_beat_clock>

L<https://en.wikipedia.org/wiki/MIDI_timecode>

=cut