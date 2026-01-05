import 'package:flutter/material.dart';
import '../models/music.dart';
import '../widgets/add_music_dialog.dart';

class MusicListScreen extends StatefulWidget {
  const MusicListScreen({super.key});

  @override
  State<MusicListScreen> createState() => _MusicListScreenState();
}

class _MusicListScreenState extends State<MusicListScreen> {
  late List<Music> _musicList;

  @override
  void initState() {
    super.initState();
    _musicList = [
      Music.create(
        albumName: 'In The End',
        musicLink: 'https://open.spotify.com/track/60a0Rd6pjrkxjPbaKzXjfq?si=ed54c2030cb0485d',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYwGBA3Zch4vi2eD2aEH_Cq136VyvxSQHHDA&s',
      ),
    ];
  }

  void _addMusic(Music music) {
    setState(() {
      _musicList.insert(0, music);
    });
  }

  void _updateMusic(int index, Music updatedMusic) {
    setState(() {
      _musicList[index] = updatedMusic;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('อัปเดตเพลงเรียบร้อย'),
        backgroundColor: Colors.green[600],
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _deleteMusic(int index) {
    final music = _musicList[index];
    setState(() {
      _musicList.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ลบ "${music.albumName}" แล้ว'),
        action: SnackBarAction(
          label: 'ยกเลิก',
          onPressed: () {
            setState(() {
              _musicList.insert(index, music);
            });
          },
        ),
        backgroundColor: Colors.grey[800],
        duration: const Duration(seconds: 4),
      ),
    );
  }

  Future<void> _showAddMusicDialog() async {
    final music = await showDialog<Music>( 
      context: context,
      builder: (context) => const AddMusicDialog(),
    );

    if (music != null) {
      _addMusic(music);
    }
  }

  Future<void> _showEditMusicDialog(int index) async {
    final music = await showDialog<Music>(
      context: context,
      builder: (context) => AddMusicDialog(musicToEdit: _musicList[index]),
    );

    if (music != null) {
      _updateMusic(index, music);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: Colors.black,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'My Music',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.deepPurple.shade900,
                      Colors.deepPurple.shade700,
                      Colors.black,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.music_note,
                    size: 80,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),
          if (_musicList.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.music_note_outlined,
                      size: 100,
                      color: Colors.grey.shade700,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'ยังไม่มีเพลง',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'เพิ่มเพลงโปรดของคุณเข้าไปในรายการ',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverReorderableList(
                onReorder: (oldIndex, newIndex) {
                  setState(() {
                    if (newIndex > oldIndex) {
                      newIndex -= 1;
                    }
                    final music = _musicList.removeAt(oldIndex);
                    _musicList.insert(newIndex, music);
                  });
                },
                itemBuilder: (context, index) {
                  final music = _musicList[index];
                  return MusicCard(
                    key: ValueKey(music.id),
                    music: music,
                    index: index,
                    onEdit: () => _showEditMusicDialog(index),
                    onDelete: () => _deleteMusic(index),
                  );
                },
                itemCount: _musicList.length,
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddMusicDialog,
        backgroundColor: Colors.green[500],
        elevation: 8,
        icon: const Icon(Icons.add, color: Colors.black),
        label: const Text(
          'เพิ่มเพลง',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class MusicCard extends StatefulWidget {
  final Music music;
  final int index;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MusicCard({
    required Key key,
    required this.music,
    required this.index,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  State<MusicCard> createState() => _MusicCardState();
}

class _MusicCardState extends State<MusicCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(widget.music.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.red.shade700,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(
          Icons.delete_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: Colors.grey[900],
            title: const Text(
              'ลบเพลง',
              style: TextStyle(color: Colors.white),
            ),
            content: Text(
              'ลบ "${widget.music.albumName}" ออกจากรายการหรือไม่?',
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(
                  'ยกเลิก',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                ),
                child: const Text(
                  'ลบ',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
      onDismissed: (direction) => widget.onDelete(),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[800]!,
            width: 1,
          ),
        ),
        child: MouseRegion(
          onEnter: (_) {
            setState(() => _isHovered = true);
          },
          onExit: (_) {
            setState(() => _isHovered = false);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: _isHovered ? Colors.grey[850] : Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isHovered ? Colors.grey[700]! : Colors.grey[800]!,
                width: 1,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              leading: ReorderableDragStartListener(
                index: widget.index,
                child: MouseRegion(
                  cursor: SystemMouseCursors.grab,
                  child: _buildAlbumArt(),
                ),
              ),
              title: Text(
                widget.music.albumName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  widget.music.musicLink,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12,
                  ),
                ),
              ),
              trailing: AnimatedOpacity(
                opacity: _isHovered ? 1.0 : 0.6,
                duration: const Duration(milliseconds: 200),
                child: PopupMenuButton<String>(
                  color: Colors.grey[900],
                  icon: Icon(
                    Icons.more_vert_rounded,
                    color: _isHovered ? Colors.green[400] : Colors.grey[600],
                  ),
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        widget.onEdit();
                        break;
                      case 'open':
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('เปิด: ${widget.music.musicLink}'),
                            backgroundColor: Colors.grey[800],
                            duration: const Duration(seconds: 2),
                          ),
                        );
                        break;
                      case 'delete':
                        widget.onDelete();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          const Icon(
                            Icons.edit,
                            color: Colors.blue,
                            size: 18,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'แก้ไข',
                            style: TextStyle(color: Colors.blue[400]),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'open',
                      child: Row(
                        children: [
                          const Icon(
                            Icons.open_in_new,
                            color: Colors.green,
                            size: 18,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'เปิดลิงค์',
                            style: TextStyle(color: Colors.green[400]),
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(color: Colors.grey),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          const Icon(
                            Icons.delete_rounded,
                            color: Colors.red,
                            size: 18,
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'ลบ',
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlbumArt() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.purple.shade700,
      ),
      child: widget.music.imageUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                widget.music.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _defaultAlbumArt();
                },
              ),
            )
          : _defaultAlbumArt(),
    );
  }

  Widget _defaultAlbumArt() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.shade600,
            Colors.purple.shade800,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Icon(
          Icons.music_note,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}
