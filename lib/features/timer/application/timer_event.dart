part of 'timer_bloc.dart';

sealed class TimerEvent extends Equatable {
  const TimerEvent();

  @override
  List<Object> get props => [];
}

/// Event for starting the timer with a specific duration.
class TimerStarted extends TimerEvent {
  const TimerStarted({required this.duration});
  final int duration;
}

/// Internal event for each tick of the timer.
class TimerTicked extends TimerEvent {
  const TimerTicked({required this.duration});
  final int duration;

  @override
  List<Object> get props => [duration];
}

/// Event for pausing the timer.
class TimerPaused extends TimerEvent {
  const TimerPaused();
}

/// Event for resetting the timer.
class TimerReset extends TimerEvent {
  const TimerReset();
}

/// Event for recording a lap time (Challenge).
class TimerLapRecorded extends TimerEvent {
  const TimerLapRecorded();
}
