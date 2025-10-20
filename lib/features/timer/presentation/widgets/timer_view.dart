import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/background.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_text.dart';

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    final laps = context.select((TimerBloc bloc) => bloc.state.laps);

    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: Stack(
        children: [
          const Background(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              const _TimerDisplay(),
              const SizedBox(height: 30),
              const ActionsButtons(),
              const Spacer(),
              if (laps.isNotEmpty) const _LapsView(),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimerDisplay extends StatelessWidget {
  const _TimerDisplay();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final progress = (state.initialDuration > 0)
        ? state.duration / state.initialDuration
        : 0.0;

    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 12,
            backgroundColor: Colors.grey.shade300.withOpacity(0.5),
          ),
          const Center(child: TimerText()),
        ],
      ),
    );
  }
}

class _LapsView extends StatelessWidget {
  const _LapsView();

  @override
  Widget build(BuildContext context) {
    final laps = context.select((TimerBloc bloc) => bloc.state.laps);
    return Expanded(
      flex: 2,
      child: ListView.builder(
        itemCount: laps.length,
        itemBuilder: (context, index) {
          final duration = laps[index];
          final minutesStr =
              ((duration / 60) % 60).floor().toString().padLeft(2, '0');
          final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');
          return ListTile(
            leading: Text(
              'Vuelta ${index + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              '$minutesStr:$secondsStr',
              style: const TextStyle(fontSize: 16),
            ),
          );
        },
      ),
    );
  }
}
