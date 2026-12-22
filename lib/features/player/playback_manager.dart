import '../../core/models/track.dart';
import '../../core/storage/storage_service.dart';
import '../../services/audio_engine.dart';
import '../../services/file_service.dart';

/// Менеджер воспроизведения (модуль 2 архитектуры).
class PlaybackManager {
  final AudioEngine engine;
  final FileService files;

  Track? currentTrack;

  PlaybackManager({required this.engine, required this.files});

  /// Диалог выбора -> открыть файл -> играть -> запись в историю (ТВОЙ модуль).
  Future<bool> openAndPlay() async {
    final path = await files.pickAudioFile();
    if (path == null) return false; // пользователь отменил выбор

    final track = _trackFromPath(path);
    currentTrack = track;

    final duration = await engine.open(path);
    if (duration == null) return false; // файл не открылся

    await engine.play();

    // Интеграция с твоим модулем: контракт соблюдён, строки непустые
    await StorageService.addHistory(track.title, track.artist);
    return true;
  }

  /// Делает Track из пути: имя файла без расширения.
  /// Если имя в формате "Исполнитель - Название", разделяет его.
  Track _trackFromPath(String path) {
    String name = path.split(RegExp(r'[\\/]+')).last;
    final dot = name.lastIndexOf('.');
    if (dot > 0) name = name.substring(0, dot);

    String title = name;
    String artist = 'Неизвестен';

    if (name.contains(' - ')) {
      final parts = name.split(' - ');
      artist = parts.first.trim();
      title = parts.sublist(1).join(' - ').trim();
    }
    if (title.isEmpty) title = name; // защита под контракт твоего модуля

    return Track(id: path, title: title, artist: artist, filePath: path);
  }
}