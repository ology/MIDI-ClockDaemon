#!/usr/bin/env perl
use strict;
use warnings;

use Test::More;
use Test::Exception;

use_ok 'MIDI::ClockDaemon';

lives_ok { MIDI::ClockDaemon::foo(666) }
    'lives through foo()';

done_testing();
