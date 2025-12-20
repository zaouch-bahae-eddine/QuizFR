import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:naturalisation/services/service_locator.dart';

Future<AudioHandler> initAudioService() async {
  return await AudioService.init(
    builder: () => MyAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.mycompany.myapp.channel.audio',
      androidNotificationChannelName: 'Naturalisation Courses',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: true,
    ),
  );
}

class MyAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final _player = AudioPlayer(); // e.g. just_audio

  // The most common callbacks:
  @override
  Future<void> play() {
    print('Playing audio!!!!!!!!!!!!!!!!!!!!!!');
    super.play();
    return _player.play();
  }

  @override
  Future<void> pause() {
    super.pause();
    return _player.pause();
  }

  @override
  Future<void> stop() {
    super.stop();
    return _player.stop();
  }

  @override
  Future<void> seek(Duration position) {
    super.seek(position);
    return _player.seek(position);
  }

  @override
  Future<void> skipToQueueItem(int i) {
    print('Skipping to queue item: $i ${queue.value[i]}');
    super.skipToQueueItem(i);
    return _player.seek(Duration.zero, index: i);
  }

  @override
  Future<void> updateQueue(List<MediaItem> newQueue) async {
    super.updateQueue(newQueue);
    await _player.setAudioSources(
      newQueue.map((item) {
        final url = item.extras?['url'] as String;
        return AudioSource.uri(Uri.parse(url));
      }).toList(),
    );
  }
}
