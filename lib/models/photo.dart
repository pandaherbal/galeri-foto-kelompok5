class Photo {
  final int id;
  final String title;
  final String? description;
  final String imageUrl;  // URL publik untuk menampilkan gambar
  final String imagePath; // Path di storage untuk menghapus gambar
  final DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.imagePath,
    required this.createdAt,
  });

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: map['id'] as int,
      title: map['title'] as String,
      description: map['description'] as String?,
      imageUrl: map['image_url'] as String,
      imagePath: map['image_path'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'image_path': imagePath,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
