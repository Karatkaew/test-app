import 'package:flutter/material.dart';
import '../models/song.dart';
import '../widgets/animated_button.dart';
import 'add_edit_song_page.dart';
import 'song_detail_page.dart';

class SongListPage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const SongListPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<SongListPage> createState() => _SongListPageState();
}

class _SongListPageState extends State<SongListPage> {
  final List<Song> songs = [];
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filtered = songs.where((s) {
      return s.title.toLowerCase().contains(searchText.toLowerCase()) ||
          s.artist.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎵 Favorite Music'),
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search song or artist...',
                filled: true,
                fillColor: Theme.of(context).cardColor,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => setState(() => searchText = v),
            ),
          ),
        ),
      ),

      /// 🔥 LIST + SLIDE
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: filtered.length,
        itemBuilder: (_, i) {
          final song = filtered[i];

          return Dismissible(
            key: ValueKey(song.id),

            /// 👉 ปัดขวา = แก้ไข
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.startToEnd) {
                final updatedSong = await Navigator.push<Song>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddEditSongPage(song: song),
                  ),
                );
                if (updatedSong != null) {
                  setState(() {
                    final index =
                        songs.indexWhere((s) => s.id == song.id);
                    songs[index] = updatedSong;
                  });
                }
                return false; // ❌ ไม่ลบ
              }

              /// 👈 ปัดซ้าย = ลบ
              if (direction == DismissDirection.endToStart) {
                return await _confirmDelete(context);
              }
              return false;
            },

            onDismissed: (_) {
              setState(() => songs.removeWhere((s) => s.id == song.id));
            },

            background: _editBg(),
            secondaryBackground: _deleteBg(),

            child: Card(
              child: ListTile(
                leading:
                    const Icon(Icons.music_note, color: Colors.pink),
                title: Text(
                  song.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(song.artist),
                trailing:
                    const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SongDetailPage(
                        song: song,
                        onUpdate: () => setState(() {}),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),

      /// ➕ FAB (คง animation เดิม)
      floatingActionButton: AnimatedButton(
        onPressed: () async {
          final newSong = await Navigator.push<Song>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditSongPage(),
            ),
          );
          if (newSong != null) {
            setState(() => songs.add(newSong));
          }
        },
        child: const FloatingActionButton(
          onPressed: null,
          child: Icon(Icons.add),
        ),
      ),
    );
  }

  /// 🔵 พื้นหลังแก้ไข
  Widget _editBg() => Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        color: Colors.blueAccent,
        child: const Row(
          children: [
            Icon(Icons.edit, color: Colors.white),
            SizedBox(width: 8),
            Text('แก้ไข', style: TextStyle(color: Colors.white)),
          ],
        ),
      );

  /// 🔴 พื้นหลังลบ
  Widget _deleteBg() => Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.redAccent,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text('ลบ', style: TextStyle(color: Colors.white)),
            SizedBox(width: 8),
            Icon(Icons.delete, color: Colors.white),
          ],
        ),
      );

  Future<bool> _confirmDelete(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('ลบเพลง'),
            content: const Text('คุณต้องการลบเพลงนี้หรือไม่?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('ยกเลิก'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text(
                  'ลบ',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ) ??
        false;
  }
}
