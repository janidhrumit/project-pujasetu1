class SamagriItem {
  final String id;
  final String name;
  final String quantity;
  final String category;
  final bool isMandatory;
  bool isChecked;

  SamagriItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    this.isMandatory = true,
    this.isChecked = false,
  });

  SamagriItem copyWith({
    String? id,
    String? name,
    String? quantity,
    String? category,
    bool? isMandatory,
    bool? isChecked,
  }) {
    return SamagriItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      isMandatory: isMandatory ?? this.isMandatory,
      isChecked: isChecked ?? this.isChecked,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category,
      'isMandatory': isMandatory,
      'isChecked': isChecked,
    };
  }

  factory SamagriItem.fromMap(Map<String, dynamic> map) {
    return SamagriItem(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      quantity: map['quantity'] ?? '',
      category: map['category'] ?? 'Pooja Essentials',
      isMandatory: map['isMandatory'] ?? true,
      isChecked: map['isChecked'] ?? false,
    );
  }
}
