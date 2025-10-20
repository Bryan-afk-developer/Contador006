part of 'timer_bloc.dart';

sealed class TimerState extends Equatable {
  const TimerState(this.duration, this.initialDuration, this.laps);
  final int duration;
  final int initialDuration; // For progress indicator challenge
  final List<int> laps; // For laps challenge

  @override
  List<Object> get props => [duration, initialDuration, laps];
}

final class TimerInitial extends TimerState {
  const TimerInitial(int duration) : super(duration, duration, const []);

  @override
  String toString() => 'TimerInitial { duration: $duration }';
}

final class TimerTicking extends TimerState {
  const TimerTicking(super.duration, super.initialDuration, super.laps);

  @override
  String toString() => 'TimerTicking { duration: $duration }';
}

final class TimerFinished extends TimerState {
  const TimerFinished(int initialDuration, List<int> laps)
      : super(0, initialDuration, laps);
}
