import 'package:media_kit/media_kit.dart';

/// Аудио-движок и аудио-вывод (модули 4 и 6 архитектуры).
/// Реализация на базе FFmpeg (libmpv) через media_kit.
class AudioEngine {
  final Player _player = Player();

  // Потоки событий для интерфейса
  Stream<Duration> get positionStream => _player.stream.position;
  Stream<Duration> get durationStream => _player.stream.duration;
  Stream<bool> get playingStream => _player.stream.playing;

  /// Открыть файл и подготовить его к воспроизведению.
  /// Возвращает длительность или null, если файл открыть нельзя.
  Future<Duration?> open(String filePath) async {
    try {
      await _player.open(Media(filePath), play: false);
      return await _player.stream.duration.first;
    } catch (e) {
      print('AudioEngine: не удалось открыть файл: $e');
      return null;
    }
  }

  Future<void> play() => _player.play();
  Future<void> pause() => _player.pause();
  Future<void> stop() => _player.stop();
  Future<void> seek(Duration position) => _player.seek(position);
  Future<void> dispose() => _player.dispose();
}