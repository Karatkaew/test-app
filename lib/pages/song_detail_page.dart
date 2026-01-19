import 'package:flutter/material.dart';
import '../models/song.dart';
import 'add_edit_song_page.dart';

class SongDetailPage extends StatelessWidget {
  final Song song;
  final VoidCallback onUpdate;

  const SongDetailPage({
    super.key,
    required this.song,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Song Detail')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(song.title,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 10),
                Text('🎤 Artist: ${song.artist}'),
                Text('💿 Album: ${song.album}'),
                Text('📅 Year: ${song.year}'),
                Text('🎼 Genre: ${song.genre}'),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Song'),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditSongPage(song: song),
                        ),
                      );
                      onUpdate();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
