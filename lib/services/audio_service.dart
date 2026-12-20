import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playAudio({required String audioPath}) async {
    try {
      // Set the release mode to stop when the audio finishes
      await _player.setReleaseMode(ReleaseMode.stop);

      // Play the audio file from the assets
      await _player.play(AssetSource('audios/$audioPath.mp3'));
    } catch (e) {
      // Handle any errors here, like logging or showing an alert
      debugPrint('Error playing audio: $e');
    }
  }

  // Optionally add a method to stop the audio
  static Future<void> stopAudio() async {
    await _player.stop();
  }
}

// import 'package:audioplayers/audioplayers.dart';
//
// class AudioService{
//
//   static void playAudio({required String audioPath}) async {
//     // Initialize the AudioPlayer
//     final player = AudioPlayer();
//
//     // Set the release mode
//     await player.setReleaseMode(ReleaseMode.stop);
//
//     // Play the audio file from the assets
//     await player.play(AssetSource('assets/audios/$audioPath'));
//   }
//
// }
