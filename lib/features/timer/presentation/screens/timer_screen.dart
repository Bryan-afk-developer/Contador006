import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart';

// Asegúrate de que estas importaciones usen el nombre correcto de tu proyecto
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';
import 'package:javerage_timer/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:javerage_timer/features/timer/domain/entities/ticker.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_view.dart';

// N.º 1: Convertimos el widget a StatefulWidget
// Esto nos permite mantener una referencia al AudioPlayer.
class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  // N.º 2: Creamos una única instancia de AudioPlayer
  // que vivirá mientras la pantalla exista.
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void dispose() {
    // N.º 3: Liberamos los recursos del AudioPlayer
    // cuando la pantalla se destruye para evitar fugas de memoria.
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          TimerBloc(timerRepository: const TimerRepositoryImpl(Ticker())),
      child: BlocListener<TimerBloc, TimerState>(
        listener: (context, state) {
          // Si el estado es "Finalizado", reproduce el sonido.
          if (state is TimerFinished) {
            // N.º 4: Usamos nuestra instancia guardada para reproducir.
            // Le indicamos que el sonido no debe repetirse en bucle.
            _audioPlayer.play(AssetSource('sounds/sound.mp3'),
                mode: PlayerMode.lowLatency);
          }
          // Si el estado NO es "Finalizado" (por ejemplo, se reinició a Initial)...
          else {
            // N.º 5: ...detenemos cualquier sonido que se esté reproduciendo.
            _audioPlayer.stop();
          }
        },
        child: const TimerView(),
      ),
    );
  }
}
