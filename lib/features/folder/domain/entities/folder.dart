class Folder {
  final String id;
  final String name;
  final String colorName;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Folder({
    required this.id,
    required this.name,
    required this.colorName,
    required this.createdAt,
    this.updatedAt,
  });

  Folder copyWith({
    String? id,
    String? name,
    String? colorName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Folder(
      id: id ?? this.id,
      name: name ?? this.name,
      colorName: colorName ?? this.colorName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
