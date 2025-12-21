import 'package:audio_service/audio_service.dart';
import 'package:naturalisation/model/audio.dart';
import 'package:naturalisation/services/service_locator.dart';

class AudioManager {
  final List<MediaItem> playList = [];
  int currentPlayed = 0;

  void loadAudioPlaylist(int chapterId) {
    // Simulate loading audios for a chapter
    List<Audio> audios = [
      Audio(id: '1', title: 'Audio 1', url: 'https://cdn.pixabay.com/audio/2025/12/18/audio_fcab73293f.mp3'),
      Audio(id: '2', title: 'Audio 2', url: 'https://cdn.pixabay.com/audio/2025/11/17/audio_a86e69ef53.mp3'),
      Audio(id: '3', title: 'Audio 3', url: 'https://cdn.pixabay.com/audio/2025/11/17/audio_673be1728d.mp3'),
    ];
    playList.clear();
    playList.addAll(
      audios.map(
        (audio) => MediaItem(
          id: audio.id,
          album: 'Chapter $chapterId',
          title: audio.title,
          extras: {'url': audio.url},
          artUri: Uri.parse('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuLyRmorxtmxnjfe60P4ygPYA214_9MXaSF4W2cjsZTwHUS-oX8e8zIlTbPr9n9YWsIzoyOXY5GFpR-mxtEjkbWZAuUIJd3FGD9nMaT3o&s=10'),
        ),
      ),
    );

    getIt<AudioHandler>().updateQueue(playList);
  }

  void play(int index) {
    if (index >= 0 && index < playList.length) {
      currentPlayed = index;
    }
    print('Playing audio index: $currentPlayed');
    getIt<AudioHandler>().skipToQueueItem(currentPlayed);
    getIt<AudioHandler>().play();
  }

  void pause() {
    getIt<AudioHandler>().pause();
  }

  void stop() {
    getIt<AudioHandler>().stop();
  }

  void seek(Duration position) {
    getIt<AudioHandler>().seek(position);
  }

  void next() {
    if (currentPlayed < playList.length - 1) {
      currentPlayed++;
    } else {
      currentPlayed = 0; // Loop back to the start
    }

    getIt<AudioHandler>().skipToQueueItem(currentPlayed);
    getIt<AudioHandler>().play();
  }

  void previous() {
    if (currentPlayed > 0) {
      currentPlayed--;
    } else {
      currentPlayed = playList.length - 1; // Loop to the end
    }

    getIt<AudioHandler>().skipToQueueItem(currentPlayed);
    getIt<AudioHandler>().play();
  }

  int getCurrentIndex() {
    return currentPlayed;
  }
}
