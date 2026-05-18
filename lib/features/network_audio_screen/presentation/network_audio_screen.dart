import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class NetworkAudioScreen extends StatefulWidget {
  const NetworkAudioScreen({super.key});

  @override
  State<NetworkAudioScreen> createState() => _NetworkAudioScreenState();
}

class _NetworkAudioScreenState extends State<NetworkAudioScreen> {
  late AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _player.setUrl(
        'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
      );
    } catch (e) {
      print("Error loading audio: $e");
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Audio Player")),
      body: Center(
        child: StreamBuilder<PlayerState>(
          stream: _player.playerStateStream,
          builder: (context, snapshot) {
            final playerState = snapshot.data;
            final processingState = playerState?.processingState;
            final playing = playerState?.playing;

            if (processingState == ProcessingState.loading ||
                processingState == ProcessingState.buffering) {
              return CircularProgressIndicator();
            } else if (playing != true) {
              return IconButton(
                icon: Icon(Icons.play_arrow, size: 64),
                onPressed: _player.play,
              );
            } else if (processingState != ProcessingState.completed) {
              return IconButton(
                icon: Icon(Icons.pause, size: 64),
                onPressed: _player.pause,
              );
            } else {
              return IconButton(
                icon: Icon(Icons.replay, size: 64),
                onPressed: () => _player.seek(Duration.zero),
              );
            }
          },
        ),
      ),
    );
  }
}
