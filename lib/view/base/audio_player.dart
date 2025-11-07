import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String audioUrl;

  AudioPlayerWidget({required this.audioUrl});

  @override
  _AudioPlayerWidgetState createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  late AudioPlayer audioPlayer;
  PlayerState audioPlayerState = PlayerState.stopped;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
      setState(() {
        audioPlayerState = state;
        isPlaying = state == PlayerState.playing;
      });
    });
  }

  @override
  void dispose() {
    audioPlayer.release();
    audioPlayer.dispose();
    super.dispose();
  }

  void _playAudio() async {
    await audioPlayer.play(AssetSource(widget.audioUrl));
  }

  void _pauseAudio() async {
    await audioPlayer.pause();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isPlaying)
                ElevatedButton(
                  onPressed: audioPlayerState == PlayerState.playing
                      ? null
                      : _playAudio,
                  child: Icon(Icons.play_arrow),
                ),
              if (isPlaying)
                ElevatedButton(
                  onPressed: audioPlayerState == PlayerState.paused
                      ? null
                      : _pauseAudio,
                  child: Icon(Icons.pause),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
