import 'dart:math';
import 'package:flutter/material.dart';
import '../models/song.dart';
import '../widgets/animated_button.dart';

class AddEditSongPage extends StatefulWidget {
  final Song? song;

  const AddEditSongPage({super.key, this.song});

  @override
  State<AddEditSongPage> createState() => _AddEditSongPageState();
}

class _AddEditSongPageState extends State<AddEditSongPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController titleCtrl;
  late TextEditingController artistCtrl;
  late TextEditingController albumCtrl;
  late TextEditingController yearCtrl;

  final genres = ['Pop', 'Rock', 'Jazz', 'Hip-Hop', 'Classical'];
  late String selectedGenre;

  bool get isEdit => widget.song != null;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.song?.title ?? '');
    artistCtrl = TextEditingController(text: widget.song?.artist ?? '');
    albumCtrl = TextEditingController(text: widget.song?.album ?? '');
    yearCtrl =
        TextEditingController(text: widget.song?.year.toString() ?? '');
    selectedGenre = widget.song?.genre ?? genres.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Song' : 'Add Song')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: artistCtrl,
                decoration: const InputDecoration(labelText: 'Artist'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: albumCtrl,
                decoration: const InputDecoration(labelText: 'Album'),
              ),
              TextFormField(
                controller: yearCtrl,
                decoration: const InputDecoration(labelText: 'Year'),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              DropdownButtonFormField<String>(
                value: selectedGenre,
                items: genres
                    .map(
                      (g) => DropdownMenuItem(value: g, child: Text(g)),
                    )
                    .toList(),
                onChanged: (v) => setState(() => selectedGenre = v!),
                decoration: const InputDecoration(labelText: 'Genre'),
              ),
              const SizedBox(height: 20),
              AnimatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (isEdit) {
                      widget.song!
                        ..title = titleCtrl.text
                        ..artist = artistCtrl.text
                        ..album = albumCtrl.text
                        ..year = int.parse(yearCtrl.text)
                        ..genre = selectedGenre;
                      Navigator.pop(context);
                    } else {
                      Navigator.pop(
                        context,
                        Song(
                          id: Random().nextInt(99999).toString(),
                          title: titleCtrl.text,
                          artist: artistCtrl.text,
                          album: albumCtrl.text,
                          year: int.parse(yearCtrl.text),
                          genre: selectedGenre,
                        ),
                      );
                    }
                  }
                },
                child: const ElevatedButton(
                  onPressed: null,
                  child: Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
