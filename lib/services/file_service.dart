import 'package:file_picker/file_picker.dart';

/// Файловый сервис (модуль 3 архитектуры).
class FileService {
  /// Открывает системный диалог выбора файла.
  /// Возвращает путь к файлу или null, если пользователь отменил выбор.
  Future<String?> pickAudioFile() async {
    // Актуальное API file_picker 12+: статический метод, без .platform
    final PlatformFile? file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['mp3'], // позже добавишь: 'wav', 'ogg', 'flac', 'm4a', 'aiff'
    );

    if (file == null) return null; // пользователь отменил выбор
    return file.path;
  }
}