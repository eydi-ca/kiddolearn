import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final AudioPlayer _sfxPlayer = AudioPlayer();
  static final AudioPlayer _animalPlayer = AudioPlayer();

  static Future<void> playTap() async {
    await _playSfx('audio/sfx/tap.mp3');
  }

  static Future<void> playSuccess() async {
    await _playSfx('audio/sfx/success.mp3');
  }

  static Future<void> playFail() async {
    await _playSfx('audio/sfx/fail.mp3');
  }

  static Future<void> playComplete() async {
    await _playSfx('audio/sfx/complete.mp3');
  }

  static Future<void> playAnimalSound(String assetPath) async {
    try {
      await _animalPlayer.stop();
      await _animalPlayer.play(AssetSource(assetPath));
    } catch (_) {
      // App still works if the sound file is missing.
    }
  }

  static Future<void> _playSfx(String path) async {
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource(path));
    } catch (_) {
      // App still works if the sound file is missing.
    }
  }
}