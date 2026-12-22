class FFmpegService {
  // Чтение метаданных (анализ контейнера)
  Future<Map<String, dynamic>> getMetadata(String filePath) async {
    // TODO: Здесь ты подключишь нативный FFmpeg для чтения тегов
    print('FFmpeg анализирует файл: $filePath');
    return {'duration': 180, 'bitrate': 320}; 
  }

  // Декодирование и подготовка потока
  Future<void> decodeAudio(String filePath) async {
    // TODO: Здесь FFmpeg будет декодировать аудио в буфер
    print('FFmpeg начал декодирование: $filePath');
  }
}