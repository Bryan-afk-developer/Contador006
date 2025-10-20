import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:javerage_timer/features/timer/domain/repositories/timer_repository.dart';

part 'timer_event.dart';
part 'timer_state.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({required TimerRepository timerRepository})
      : _timerRepository = timerRepository,
        super(const TimerInitial(60)) {
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPaused>(_onPaused);
    on<TimerReset>(_onReset);
    on<TimerLapRecorded>(_onLapRecorded);
  }

  final TimerRepository _timerRepository;
  int _initialDuration = 60;

  StreamSubscription<int>? _tickerSubscription;

  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    _initialDuration = event.duration;
    emit(TimerTicking(event.duration, _initialDuration, const []));
    _tickerSubscription?.cancel();
    _tickerSubscription = _timerRepository.ticker().listen(
        (ticks) => add(TimerTicked(duration: _initialDuration - (ticks + 1))));
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    emit(
      event.duration > 0
          ? TimerTicking(event.duration, _initialDuration, state.laps)
          : TimerFinished(_initialDuration, state.laps),
    );
  }

  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      _tickerSubscription?.pause();
      emit(TimerInitial(state.duration));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(TimerInitial(_initialDuration));
  }

  void _onLapRecorded(TimerLapRecorded event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final newLaps = List<int>.from(state.laps)..add(state.duration);
      emit(TimerTicking(state.duration, state.initialDuration, newLaps));
    }
  }
}
