class SavedPlace {
  final int? id;
  final int userId;
  final String name;
  final String province;
  final String description;
  final String imageUrl;

  SavedPlace({
    this.id,
    required this.userId,
    required this.name,
    required this.province,
    required this.description,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'province': province,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  factory SavedPlace.fromMap(Map<String, dynamic> map) {
    return SavedPlace(
      id: map['id'],
      userId: map['userId'],
      name: map['name'],
      province: map['province'],
      description: map['description'],
      imageUrl: map['imageUrl'],
    );
  }
}