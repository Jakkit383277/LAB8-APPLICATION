import 'package:flutter/material.dart';
import '../models/music.dart';

class AddMusicDialog extends StatefulWidget {
  final Music? musicToEdit;

  const AddMusicDialog({super.key, this.musicToEdit});

  @override
  State<AddMusicDialog> createState() => _AddMusicDialogState();
}

class _AddMusicDialogState extends State<AddMusicDialog> {
  late TextEditingController _albumNameController;
  late TextEditingController _musicLinkController;
  late TextEditingController _imageUrlController;

  @override
  void initState() {
    super.initState();
    _albumNameController = TextEditingController(
      text: widget.musicToEdit?.albumName ?? '',
    );
    _musicLinkController = TextEditingController(
      text: widget.musicToEdit?.musicLink ?? '',
    );
    _imageUrlController = TextEditingController(
      text: widget.musicToEdit?.imageUrl ?? '',
    );
  }

  @override
  void dispose() {
    _albumNameController.dispose();
    _musicLinkController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _handleAddMusic() {
    final albumName = _albumNameController.text.trim();
    final musicLink = _musicLinkController.text.trim();
    final imageUrl = _imageUrlController.text.trim();

    if (albumName.isEmpty || musicLink.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณากรอกข้อมูลให้ครบถ้วน')),
      );
      return;
    }

    if (widget.musicToEdit != null) {
      // แก้ไข
      final updatedMusic = widget.musicToEdit!.copyWith(
        albumName: albumName,
        musicLink: musicLink,
        imageUrl: imageUrl,
      );
      Navigator.of(context).pop(updatedMusic);
    } else {
      // เพิ่มใหม่
      final newMusic = Music.create(
        albumName: albumName,
        musicLink: musicLink,
        imageUrl: imageUrl,
      );
      Navigator.of(context).pop(newMusic);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.musicToEdit != null;

    return AlertDialog(
      title: Text(isEditing ? 'แก้ไขเพลง' : 'เพิ่มเพลงใหม่'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _albumNameController,
              decoration: const InputDecoration(
                labelText: 'ชื่ออัลบัม',
                hintText: 'เช่น Album Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.music_note),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _musicLinkController,
              decoration: const InputDecoration(
                labelText: 'ลิงค์เพลง',
                hintText: 'https://open.spotify.com/...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
              maxLines: null,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _imageUrlController,
              decoration: const InputDecoration(
                labelText: 'URL รูปภาพ (Album Art)',
                hintText: 'https://example.com/image.jpg',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
              ),
              maxLines: null,
            ),
            if (_imageUrlController.text.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    _imageUrlController.text,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 150,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(Icons.broken_image, size: 50),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('ยกเลิก'),
        ),
        FilledButton(
          onPressed: _handleAddMusic,
          child: Text(isEditing ? 'บันทึก' : 'เพิ่ม'),
        ),
      ],
    );
  }
}

