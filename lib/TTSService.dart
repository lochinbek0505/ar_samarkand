
import 'package:flutter_tts/flutter_tts.dart';
import 'package:logger/logger.dart';

class TTSService {
  final FlutterTts _flutterTts = FlutterTts();
  final Logger _logger = Logger();

  TTSService() {
    _initTTS();
  }

  void _initTTS() async {
    await _flutterTts.setLanguage('uz_UZ');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  Future<void> speak(String text, {String languageCode = 'uz'}) async {
    try {
      if (languageCode == 'uz') {
        await _flutterTts.setLanguage('uz_UZ');
      } else if (languageCode == 'en') {
        await _flutterTts.setLanguage('en_US');
      } else if (languageCode == 'ru') {
        await _flutterTts.setLanguage('ru_RU');
      }

      await _flutterTts.speak(text);
      _logger.i('Speaking: $text ($languageCode)');
    } catch (e) {
      _logger.e('Error speaking: $e');
    }
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }

  Future<void> pause() async {
    await _flutterTts.pause();
  }
}