import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart'; // без этого MediaKit не найдётся
import 'core/storage/storage_service.dart';
import 'features/player/playback_manager.dart';
import 'services/audio_engine.dart';
import 'services/file_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();   // ОБЯЗАТЕЛЬНО до создания любого Player
  await StorageService.init();
  runApp(const AudioPlayerApp());
}

class AudioPlayerApp extends StatelessWidget {
  const AudioPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: PlayerScreen(),
    );
  }
}

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final PlaybackManager _manager;

  @override
  void initState() {
    super.initState();
    _manager = PlaybackManager(
      engine: AudioEngine(),
      files: FileService(),
    );
  }

  @override
  void dispose() {
    _manager.engine.dispose();
    super.dispose();
  }

  Future<void> _openAndPlay() async {
    final ok = await _manager.openAndPlay();
    setState(() {}); // обновить название трека на экране

    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось открыть файл')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Аудиопроигрыватель (ИП)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _manager.currentTrack?.title ?? 'Файл не выбран',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              _manager.currentTrack?.artist ?? '',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),

            // Текущее время воспроизведения
            StreamBuilder<Duration>(
              stream: _manager.engine.positionStream,
              builder: (context, snapshot) {
                return Text(
                  _format(snapshot.data ?? Duration.zero),
                  style: Theme.of(context).textTheme.headlineSmall,
                );
              },
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _openAndPlay,
                  child: const Text('Открыть MP3'),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.play_arrow, size: 40),
                  onPressed: () => _manager.engine.play(),
                ),
                IconButton(
                  icon: const Icon(Icons.pause, size: 40),
                  onPressed: () => _manager.engine.pause(),
                ),
                IconButton(
                  icon: const Icon(Icons.stop, size: 40),
                  onPressed: () => _manager.engine.stop(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _format(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}