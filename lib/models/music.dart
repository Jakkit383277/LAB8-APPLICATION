// Music Album Model
class Music {
  final String id;
  final String albumName;
  final String musicLink;
  final String imageUrl;
  final DateTime createdAt;

  Music({
    required this.id,
    required this.albumName,
    required this.musicLink,
    this.imageUrl = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Factory constructor สำหรับสร้าง Music ใหม่พร้อม ID อัตโนมัติ
  factory Music.create({
    required String albumName,
    required String musicLink,
    String imageUrl = '',
  }) {
    return Music(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      albumName: albumName,
      musicLink: musicLink,
      imageUrl: imageUrl,
    );
  }

  // สร้าง copy ของ Music พร้อมแก้ไขบางค่า
  Music copyWith({
    String? albumName,
    String? musicLink,
    String? imageUrl,
  }) {
    return Music(
      id: id,
      albumName: albumName ?? this.albumName,
      musicLink: musicLink ?? this.musicLink,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt,
    );
  }

  @override
  String toString() {
    return 'Music(id: $id, albumName: $albumName, musicLink: $musicLink, imageUrl: $imageUrl)';
  }
}
