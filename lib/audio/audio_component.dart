import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:naturalisation/services/service_locator.dart';

class AudioComponent extends StatefulWidget {
  const AudioComponent({super.key});

  @override
  State<AudioComponent> createState() => _AudioComponentState();
}

class _AudioComponentState extends State<AudioComponent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: 200,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        color: Colors.blueGrey,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            color: Colors.white,
            margin: EdgeInsets.all(16),
            child: Icon(Icons.music_note),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Audio Title',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                AudioSlider(),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(Icons.skip_previous, color: Colors.white),
                      onPressed: () {
                        getIt<AudioHandler>().skipToPrevious();
                      },
                    ),
                    PlayButton(),
                    IconButton(
                      icon: Icon(Icons.skip_next, color: Colors.white),
                      onPressed: () {
                        getIt<AudioHandler>().skipToNext();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AudioSlider extends StatefulWidget {
  const AudioSlider({super.key});

  @override
  State<AudioSlider> createState() => _AudioSliderStateful();
}

class _AudioSliderStateful extends State<AudioSlider> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<MediaItem?>(
      stream: getIt<AudioHandler>().mediaItem,
      builder: (context, mediaSnap) {
        final total = mediaSnap.data?.duration ?? Duration.zero;

        return StreamBuilder<Duration>(
          stream: AudioService.position,
          builder: (context, posSnap) {
            final pos = posSnap.data ?? Duration.zero;

            final maxMs = total.inMilliseconds.toDouble().clamp(
              1,
              double.infinity,
            );
            final valMs = pos.inMilliseconds.toDouble().clamp(0, maxMs);

            return Slider(
              value: valMs.toDouble(),
              max: maxMs.toDouble(),
              onChanged: (v) =>
                  getIt<AudioHandler>().seek(Duration(milliseconds: v.round())),
            );
          },
        );
      },
    );
  }
}

class PlayButton extends StatefulWidget {
  const PlayButton({super.key});

  @override
  State<PlayButton> createState() => _PlayButtonStateful();
}

class _PlayButtonStateful extends State<PlayButton> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PlaybackState>(
      stream: getIt<AudioHandler>().playbackState,
      builder: (context, snapshot) {
        final loading =
            snapshot.data?.processingState == AudioProcessingState.loading ||
            snapshot.data?.processingState == AudioProcessingState.buffering;
        final playing = snapshot.data?.playing ?? false;

        // TODO later: show loading indicator
        if (loading && !playing) {
          return CircularProgressIndicator();
        }

        return IconButton(
          icon: Icon(playing ? Icons.pause : Icons.play_arrow),
          onPressed: () {
            if (playing) {
              getIt<AudioHandler>().pause();
            } else {
              getIt<AudioHandler>().play();
            }
          },
        );
      },
    );
  }
}
