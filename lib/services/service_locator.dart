import 'package:audio_service/audio_service.dart';
import 'package:get_it/get_it.dart';
import 'package:naturalisation/audio/audio_handler.dart';

// Create a global instance (or use GetIt.instance)
final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerSingleton<AudioHandler>(await initAudioService());
}
