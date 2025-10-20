import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';

class TimerText extends StatelessWidget {
  const TimerText({super.key});

  Future<void> _showDurationPicker(BuildContext context) async {
    final bloc = context.read<TimerBloc>();
    if (bloc.state is! TimerInitial) return;

    String? minutes;
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Establecer Duración (minutos)'),
          content: TextField(
            onChanged: (value) => minutes = value,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: "Minutos"),
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: const Text('Establecer'),
              onPressed: () {
                final newDuration = (int.tryParse(minutes ?? '') ?? 0) * 60;
                if (newDuration > 0) {
                  bloc.add(TimerStarted(duration: newDuration));
                }
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final duration = context.select((TimerBloc bloc) => bloc.state.duration);
    final minutesStr =
        ((duration / 60) % 60).floor().toString().padLeft(2, '0');
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');
    return GestureDetector(
      onTap: () => _showDurationPicker(context),
      child: Text(
        '$minutesStr:$secondsStr',
        style: Theme.of(context)
            .textTheme
            .headlineLarge
            ?.copyWith(fontSize: 60, fontWeight: FontWeight.bold),
      ),
    );
  }
}
