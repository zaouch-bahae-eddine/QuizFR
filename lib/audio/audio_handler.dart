import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
// import 'package:audio_session/audio_session.dart';
import 'package:naturalisation/model/audio.dart';

Future<AudioHandler> initAudioService() async {
  //  final session = await AudioSession.instance;
  //  await session.configure(const AudioSessionConfiguration.music());

  print('Initializing Audio Service');
  return await AudioService.init(
    builder: () => AppAudioHandler(),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.mycompany.myapp.channel.audio',
      androidNotificationChannelName: 'Naturalisation Courses',
      androidNotificationOngoing: true,
      androidStopForegroundOnPause: true,
    ),
  );
}

class AppAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final _player = AudioPlayer(); // e.g. just_audio
  final List<MediaItem> _mediaItems = [];
  int currentPlayedIndex = 0;

  AppAudioHandler() {
    // Listen to stats from the audio player and forward them to AudioService clients.
    _player.playerStateStream.listen((state) {
      final playing = state.playing;
      final processingState = {
        ProcessingState.idle: AudioProcessingState.idle,
        ProcessingState.loading: AudioProcessingState.loading,
        ProcessingState.buffering: AudioProcessingState.buffering,
        ProcessingState.ready: AudioProcessingState.ready,
        ProcessingState.completed: AudioProcessingState.completed,
      }[_player.processingState]!;

      playbackState.add(
        playbackState.value.copyWith(
          controls: [
            MediaControl.skipToPrevious,
            if (playing) MediaControl.pause else MediaControl.play,
            MediaControl.stop,
            MediaControl.skipToNext,
          ],
          systemActions: const {
            MediaAction.seek,
            MediaAction.seekForward,
            MediaAction.seekBackward,
          },
          androidCompactActionIndices: const [0, 1, 3],
          processingState: processingState,
          playing: playing,
          updatePosition: _player.position,
          bufferedPosition: _player.bufferedPosition,
        ),
      );
    });
  }

  void loadAudioPlaylist(int chapterId) {
    // TODO Implement loading audio urls
    // Simulate loading audios for a chapter
    List<Audio> audios = [
      Audio(
        id: '1',
        title: 'Section 1 Audio',
        url: 'https://cdn.pixabay.com/audio/2025/12/18/audio_fcab73293f.mp3',
        snipetUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuLyRmorxtmxnjfe60P4ygPYA214_9MXaSF4W2cjsZTwHUS-oX8e8zIlTbPr9n9YWsIzoyOXY5GFpR-mxtEjkbWZAuUIJd3FGD9nMaT3o&s=10',
      ),
      Audio(
        id: '2',
        title: 'Section 2 Audio',
        url: 'https://cdn.pixabay.com/audio/2025/11/17/audio_a86e69ef53.mp3',
        snipetUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuLyRmorxtmxnjfe60P4ygPYA214_9MXaSF4W2cjsZTwHUS-oX8e8zIlTbPr9n9YWsIzoyOXY5GFpR-mxtEjkbWZAuUIJd3FGD9nMaT3o&s=10',
      ),
      Audio(
        id: '3',
        title: 'Section 3 Audio',
        url: 'https://cdn.pixabay.com/audio/2025/11/17/audio_673be1728d.mp3',
        snipetUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuLyRmorxtmxnjfe60P4ygPYA214_9MXaSF4W2cjsZTwHUS-oX8e8zIlTbPr9n9YWsIzoyOXY5GFpR-mxtEjkbWZAuUIJd3FGD9nMaT3o&s=10',
      ),
    ];
    _mediaItems.clear();
    _mediaItems.addAll(
      audios.map(
        (audio) => MediaItem(
          id: audio.id,
          album: 'Chapter $chapterId',
          title: audio.title,
          extras: {'url': audio.url},
          artUri: Uri.parse(audio.snipetUrl),
        ),
      ),
    );
    currentPlayedIndex = 0;
    updateQueue(_mediaItems);
  }

  @override
  Future<void> play() {
    skipToQueueItem(currentPlayedIndex);
    return _player.play();
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> stop() {
    currentPlayedIndex = 0;
    return _player.stop();
  }

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> skipToQueueItem(int i) {
    currentPlayedIndex = i;

    _player.seek(Duration.zero, index: currentPlayedIndex);
    mediaItem.add(
      queue.value[currentPlayedIndex].copyWith(duration: _player.duration),
    );
    return Future.value();
  }

  @override
  Future<void> skipToNext() {
    currentPlayedIndex = (currentPlayedIndex + 1) % _mediaItems.length;
    return skipToQueueItem(currentPlayedIndex);
  }

  @override
  Future<void> skipToPrevious() {
    currentPlayedIndex =
        (currentPlayedIndex - 1 + _mediaItems.length) % _mediaItems.length;
    return skipToQueueItem(currentPlayedIndex);
  }

  @override
  Future<void> updateQueue(List<MediaItem> newQueue) async {
    queue.add(newQueue);
    await _player.setAudioSources(
      newQueue.map((item) {
        final url = item.extras?['url'] as String;
        return AudioSource.uri(Uri.parse(url));
      }).toList(),
    );
  }
}
